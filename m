From: "Shaffle" <mmarsalko+github@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] unfloader: init at version 2.2
Date: Sun, 04 May 2025 19:34:34 +0000
Message-ID: <404193.patch.a3702099ff31@nixpkgs.nixlore.dev>
In-Reply-To: <404193@nixpkgs.nixlore.dev>
References: <404193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404193/commits/a3702099ff31096960357d4a4e93311fca16419c
X-GitHub-Login: mmarsalko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix       |  6 +++
 pkgs/by-name/un/unfloader/package.nix | 71 +++++++++++++++++++++++++++
 2 files changed, 77 insertions(+)
 create mode 100644 pkgs/by-name/un/unfloader/package.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 353b28d3d332..109420baab74 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -16237,6 +16237,12 @@
     githubId = 117842;
     name = "Henri Bourcereau";
   };
+  mmarsalko = {
+    email = "mmarsalko+github@protonmail.com";
+    github = "mmarsalko";
+    githubId = 1740924;
+    name = "Matthew Marsalko";
+  };
   mmesch = {
     github = "MMesch";
     githubId = 2597803;
diff --git a/pkgs/by-name/un/unfloader/package.nix b/pkgs/by-name/un/unfloader/package.nix
new file mode 100644
index 000000000000..8fefaa482c66
--- /dev/null
+++ b/pkgs/by-name/un/unfloader/package.nix
@@ -0,0 +1,71 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  ncurses,
+  libftdi1,
+  libusb1,
+  pkg-config,
+  nix-update-script,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "unfloader";
+  version = "2.2";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "buu342";
+    repo = "N64-UNFLoader";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-nps1xhp/gLJspMr1cua7wvD9PoXte/fB8XJB7559D+k=";
+  };
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  buildInputs = [
+    ncurses
+    libftdi1
+    libusb1
+  ];
+
+  # Patch the Makefile to use dynamic libraries instead of static ones
+  preBuild = ''
+    export NIX_LDFLAGS="-lusb-1.0 -lftdi1 $NIX_LDFLAGS"
+
+    # Create symlinks with the static library names pointing to the shared libraries
+    mkdir -p staticlibs
+    ln -sf ${libusb1}/lib/libusb-1.0.so staticlibs/libusb-1.0.a
+    ln -sf ${libftdi1}/lib/libftdi1.so staticlibs/libftdi1.a
+    export LIBRARY_PATH=$LIBRARY_PATH:$(pwd)/staticlibs
+  '';
+  sourceRoot = "${finalAttrs.src.name}/UNFLoader";
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/bin
+    install -D -m 0755 UNFLoader $out/bin/${finalAttrs.pname}
+
+    runHook postInstall
+  '';
+
+  passthru.updateScript = nix-update-script { };
+  meta = {
+    description = "USB ROM uploader and debug manager for N64 flashcarts";
+    longDescription = ''
+      UNFLoader is a tool that allows you to upload ROM files, debug applications,
+      and view and modify your device's memory in real time. It provides an interface
+      for communication between your PC and the N64 flashcart devices.
+    '';
+    homepage = "https://github.com/buu342/N64-UNFLoader";
+    license = lib.licenses.wtfpl;
+    maintainers = [ lib.maintainers.mmarsalko ];
+    platforms = lib.platforms.linux;
+    mainProgram = "UNFLoader";
+  };
+})
