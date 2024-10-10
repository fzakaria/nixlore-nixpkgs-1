From: "Tristan Ross" <tristan.ross@midstall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] muvm: init from krun as 0.2.0
Date: Thu, 10 Oct 2024 20:02:43 +0000
Message-ID: <347792.patch.3998e8369521@nixpkgs.nixlore.dev>
In-Reply-To: <347792@nixpkgs.nixlore.dev>
References: <347792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347792/commits/3998e8369521ffc6e89acc9518925504eac0e4e9
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/kr/krun/package.nix | 70 ----------------------------
 pkgs/by-name/mu/muvm/package.nix | 78 ++++++++++++++++++++++++++++++++
 2 files changed, 78 insertions(+), 70 deletions(-)
 delete mode 100644 pkgs/by-name/kr/krun/package.nix
 create mode 100644 pkgs/by-name/mu/muvm/package.nix

diff --git a/pkgs/by-name/kr/krun/package.nix b/pkgs/by-name/kr/krun/package.nix
deleted file mode 100644
index 216c92e86b9b..000000000000
--- a/pkgs/by-name/kr/krun/package.nix
+++ /dev/null
@@ -1,70 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  fetchpatch,
-  rustPlatform,
-  libkrun,
-  makeWrapper,
-  passt,
-  sommelier,
-  mesa,
-  withSommelier ? false,
-}:
-
-rustPlatform.buildRustPackage rec {
-  pname = "krun";
-  version = "0-unstable-2024-06-18";
-
-  src = fetchFromGitHub {
-    owner = "slp";
-    repo = pname;
-    rev = "912afa5c6525b7c8f83dffd65ec4b1425b3f7521";
-    hash = "sha256-rDuxv3UakAemDnj4Nsbpqsykts2IcseuQmDwO24L+u8=";
-  };
-
-  patches = [
-    (fetchpatch {
-      url = "https://github.com/slp/krun/pull/39.diff";
-      hash = "sha256-CV69L+VDDLRcWgpgDCAYKLlTU9ytFcHhzNgOibWD8KY=";
-    })
-    (fetchpatch {
-      url = "https://github.com/slp/krun/pull/38.diff";
-      hash = "sha256-cK3iDhh+33H16V65lWUXahjmpSxI1HhiLUmkjfkRB7A=";
-    })
-  ];
-
-  useFetchCargoVendor = true;
-  cargoHash = "sha256-5zrwxyzt9ZEdUNUMnCaFUVpaO53RAabVdtib9LG6Q1s=";
-
-  nativeBuildInputs = [
-    rustPlatform.bindgenHook
-    makeWrapper
-  ];
-
-  buildInputs = [
-    (libkrun.override {
-      withGpu = true;
-      withNet = true;
-    })
-  ];
-
-  # Allow for sommelier to be disabled as it can cause problems.
-  wrapArgs = [
-    "--prefix PATH : ${lib.makeBinPath (lib.optional withSommelier [ sommelier ] ++ [ passt ])}"
-  ];
-
-  postFixup = ''
-    wrapProgram $out/bin/krun $wrapArgs \
-      --set-default OPENGL_DRIVER ${mesa.driverLink}
-  '';
-
-  meta = {
-    description = "Run programs from your system in a microVM";
-    homepage = "https://github.com/slp/krun";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ RossComputerGuy ];
-    platforms = libkrun.meta.platforms;
-    mainProgram = "krun";
-  };
-}
diff --git a/pkgs/by-name/mu/muvm/package.nix b/pkgs/by-name/mu/muvm/package.nix
new file mode 100644
index 000000000000..c81ca2035300
--- /dev/null
+++ b/pkgs/by-name/mu/muvm/package.nix
@@ -0,0 +1,78 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  fetchpatch,
+  rustPlatform,
+  libkrun,
+  makeWrapper,
+  passt,
+  dhcpcd,
+  sommelier,
+  systemd,
+  udev,
+  pkg-config,
+  withSommelier ? false,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "muvm";
+  version = "0.2.0";
+
+  src = fetchFromGitHub {
+    owner = "AsahiLinux";
+    repo = pname;
+    rev = "muvm-${version}";
+    hash = "sha256-eB60LjI1Qr85MPtQh0Fb5ihzBahz95tXaozNe8q6o3o=";
+  };
+
+  useFetchCargoVendor = true;
+  cargoHash = "sha256-B3klydX4xlop0pZUzMoxMjeRV7ZqWfKY+LhL+wFS4kM=";
+
+  postPatch = ''
+    substituteAll crates/muvm/src/guest/bin/muvm-guest.rs \
+      --replace-fail "/usr/lib/systemd/systemd-udevd" "${systemd}/lib/systemd/systemd-udevd"
+  '';
+
+  nativeBuildInputs = [
+    rustPlatform.bindgenHook
+    makeWrapper
+    pkg-config
+  ];
+
+  buildInputs = [
+    (libkrun.override {
+      withBlk = true;
+      withGpu = true;
+      withNet = true;
+    })
+    udev
+  ];
+
+  # Allow for sommelier to be disabled as it can cause problems.
+  wrapArgs = [
+    "--prefix PATH : ${
+      lib.makeBinPath (
+        lib.optional withSommelier sommelier
+        ++ [
+          dhcpcd
+          passt
+          (placeholder "out")
+        ]
+      )
+    }"
+  ];
+
+  postFixup = ''
+    wrapProgram $out/bin/muvm $wrapArgs
+  '';
+
+  meta = {
+    description = "Run programs from your system in a microVM";
+    homepage = "https://github.com/AsahiLinux/muvm";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ RossComputerGuy ];
+    platforms = libkrun.meta.platforms;
+    mainProgram = "muvm";
+  };
+}
