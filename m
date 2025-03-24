From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] crosvm: Update crosvm and migrate to by-name
Date: Mon, 24 Mar 2025 20:52:52 +0000
Message-ID: <392859.patch.f2cf9b116801@nixpkgs.nixlore.dev>
In-Reply-To: <392859@nixpkgs.nixlore.dev>
References: <392859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392859/commits/f2cf9b1168012b856a20415aef59dd60eb796c4e
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../virtualization/crosvm/default.nix         | 91 -------------------
 pkgs/by-name/cr/crosvm/package.nix            | 91 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 91 insertions(+), 93 deletions(-)
 delete mode 100644 pkgs/applications/virtualization/crosvm/default.nix
 create mode 100644 pkgs/by-name/cr/crosvm/package.nix

diff --git a/pkgs/applications/virtualization/crosvm/default.nix b/pkgs/applications/virtualization/crosvm/default.nix
deleted file mode 100644
index 0971bcf3b788..000000000000
--- a/pkgs/applications/virtualization/crosvm/default.nix
+++ /dev/null
@@ -1,91 +0,0 @@
-{
-  lib,
-  rustPlatform,
-  fetchgit,
-  pkg-config,
-  protobuf,
-  python3,
-  wayland-scanner,
-  libcap,
-  libdrm,
-  libepoxy,
-  minijail,
-  virglrenderer,
-  wayland,
-  wayland-protocols,
-  writeShellScript,
-  unstableGitUpdater,
-  nix-update,
-  pkgsCross,
-}:
-
-rustPlatform.buildRustPackage {
-  pname = "crosvm";
-  version = "0-unstable-2025-03-14";
-
-  src = fetchgit {
-    url = "https://chromium.googlesource.com/chromiumos/platform/crosvm";
-    rev = "af765802907dafe1ae1d1f39704c5020a882d362";
-    hash = "sha256-p15gljpEaSloorT37J8Akn5DaqkjVD/QInik4FaF1HE=";
-    fetchSubmodules = true;
-  };
-
-  separateDebugInfo = true;
-
-  useFetchCargoVendor = true;
-  cargoHash = "sha256-3+gV/4l+N4U2zZWU+UtA1gcmdwnXavbhBPQOB3hhGDk=";
-
-  nativeBuildInputs = [
-    pkg-config
-    protobuf
-    python3
-    rustPlatform.bindgenHook
-    wayland-scanner
-  ];
-
-  buildInputs = [
-    libcap
-    libdrm
-    libepoxy
-    minijail
-    virglrenderer
-    wayland
-    wayland-protocols
-  ];
-
-  preConfigure = ''
-    patchShebangs third_party/minijail/tools/*.py
-  '';
-
-  CROSVM_USE_SYSTEM_MINIGBM = true;
-  CROSVM_USE_SYSTEM_VIRGLRENDERER = true;
-
-  buildFeatures = [ "virgl_renderer" ];
-
-  passthru = {
-    updateScript = writeShellScript "update-crosvm.sh" ''
-      set -ue
-      ${lib.escapeShellArgs (unstableGitUpdater {
-        url = "https://chromium.googlesource.com/crosvm/crosvm.git";
-        hardcodeZeroVersion = true;
-      })}
-      exec ${lib.getExe nix-update} --version=skip
-    '';
-
-    tests = {
-      musl = pkgsCross.musl64.crosvm;
-    };
-  };
-
-  meta = with lib; {
-    description = "Secure virtual machine monitor for KVM";
-    homepage = "https://crosvm.dev/";
-    mainProgram = "crosvm";
-    maintainers = with maintainers; [ qyliss ];
-    license = licenses.bsd3;
-    platforms = [
-      "aarch64-linux"
-      "x86_64-linux"
-    ];
-  };
-}
diff --git a/pkgs/by-name/cr/crosvm/package.nix b/pkgs/by-name/cr/crosvm/package.nix
new file mode 100644
index 000000000000..b3de4510c082
--- /dev/null
+++ b/pkgs/by-name/cr/crosvm/package.nix
@@ -0,0 +1,91 @@
+{
+  lib,
+  rustPlatform,
+  fetchgit,
+  pkg-config,
+  protobuf,
+  python3,
+  wayland-scanner,
+  libcap,
+  libdrm,
+  libepoxy,
+  minijail,
+  virglrenderer,
+  wayland,
+  wayland-protocols,
+  writeShellScript,
+  unstableGitUpdater,
+  nix-update,
+  pkgsCross,
+}:
+
+rustPlatform.buildRustPackage {
+  pname = "crosvm";
+  version = "0-unstable-2025-03-24";
+
+  src = fetchgit {
+    url = "https://chromium.googlesource.com/chromiumos/platform/crosvm";
+    rev = "a77049569a6e55b0a2404f9a949d99abc237f52c";
+    hash = "sha256-0vk/BfrbPhYfcfkiMrcViWSkRLRmk/DllUoD9CN9mhc=";
+    fetchSubmodules = true;
+  };
+
+  separateDebugInfo = true;
+
+  useFetchCargoVendor = true;
+  cargoHash = "sha256-W+oQ11sbGcA6EfFZZuvSFFYwmR1dRKCP7HvSTTODO14=";
+
+  nativeBuildInputs = [
+    pkg-config
+    protobuf
+    python3
+    rustPlatform.bindgenHook
+    wayland-scanner
+  ];
+
+  buildInputs = [
+    libcap
+    libdrm
+    libepoxy
+    minijail
+    virglrenderer
+    wayland
+    wayland-protocols
+  ];
+
+  preConfigure = ''
+    patchShebangs third_party/minijail/tools/*.py
+  '';
+
+  CROSVM_USE_SYSTEM_MINIGBM = true;
+  CROSVM_USE_SYSTEM_VIRGLRENDERER = true;
+
+  buildFeatures = [ "virgl_renderer" ];
+
+  passthru = {
+    updateScript = writeShellScript "update-crosvm.sh" ''
+      set -ue
+      ${lib.escapeShellArgs (unstableGitUpdater {
+        url = "https://chromium.googlesource.com/crosvm/crosvm.git";
+        hardcodeZeroVersion = true;
+      })}
+      exec ${lib.getExe nix-update} --version=skip
+    '';
+
+    tests = {
+      musl = pkgsCross.musl64.crosvm;
+    };
+  };
+
+  meta = with lib; {
+    description = "Secure virtual machine monitor for KVM";
+    homepage = "https://crosvm.dev/";
+    mainProgram = "crosvm";
+    maintainers = with maintainers; [ qyliss ];
+    license = licenses.bsd3;
+    platforms = [
+      "aarch64-linux"
+      "x86_64-linux"
+    ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index baa65be81ca7..a04c9f1af7af 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2132,8 +2132,6 @@ with pkgs;
 
   cot = with python3Packages; toPythonApplication cot;
 
-  crosvm = callPackage ../applications/virtualization/crosvm { };
-
   crossplane = with python3Packages; toPythonApplication crossplane;
 
   csv2md = with python3Packages; toPythonApplication csv2md;
