From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] libgbm: init at 24.3.1
Date: Wed, 18 Sep 2024 13:16:00 +0000
Message-ID: <342794.patch.844b566ebdde@nixpkgs.nixlore.dev>
In-Reply-To: <342794@nixpkgs.nixlore.dev>
References: <342794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342794/commits/844b566ebdde32d8ccadeaf9fb23fb3ba93c9ba4
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/mesa/gbm.nix | 55 +++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix         |  2 +
 2 files changed, 57 insertions(+)
 create mode 100644 pkgs/development/libraries/mesa/gbm.nix

diff --git a/pkgs/development/libraries/mesa/gbm.nix b/pkgs/development/libraries/mesa/gbm.nix
new file mode 100644
index 000000000000..61a502adffda
--- /dev/null
+++ b/pkgs/development/libraries/mesa/gbm.nix
@@ -0,0 +1,55 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitLab,
+  libglvnd,
+  bison,
+  flex,
+  meson,
+  pkg-config,
+  ninja,
+  python3Packages,
+  libdrm,
+}:
+
+let
+  common = import ./common.nix { inherit lib fetchFromGitLab; };
+in
+stdenv.mkDerivation {
+  pname = "mesa-libgbm";
+  inherit (common) version src meta;
+
+  mesonAutoFeatures = "disabled";
+
+  mesonFlags = [
+    "--sysconfdir=/etc"
+
+    (lib.mesonEnable "gbm" true)
+    (lib.mesonOption "gbm-backends-path" "${libglvnd.driverLink}/lib/gbm")
+
+    (lib.mesonEnable "egl" false)
+    (lib.mesonEnable "glx" false)
+    (lib.mesonEnable "zlib" false)
+
+    (lib.mesonOption "platforms" "")
+    (lib.mesonOption "gallium-drivers" "")
+    (lib.mesonOption "vulkan-drivers" "")
+    (lib.mesonOption "vulkan-layers" "")
+  ];
+
+  strictDeps = true;
+
+  propagatedBuildInputs = [ libdrm ];
+
+  nativeBuildInputs = [
+    bison
+    flex
+    meson
+    pkg-config
+    ninja
+    python3Packages.packaging
+    python3Packages.python
+    python3Packages.mako
+    python3Packages.pyyaml
+  ];
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 01c6577578b1..9f383a7afc4f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10244,6 +10244,8 @@ with pkgs;
 
   mesa_i686 = pkgsi686Linux.mesa; # make it build on Hydra
 
+  libgbm = callPackage ../development/libraries/mesa/gbm.nix {};
+
   ## End libGL/libGLU/Mesa stuff
 
   midivisualizer = darwin.apple_sdk_11_0.callPackage ../applications/audio/midivisualizer {
