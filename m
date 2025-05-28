From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nvidia-vaapi-driver: move to by-name
Date: Wed, 28 May 2025 20:09:55 +0000
Message-ID: <411869.patch.8644418c8dd1@nixpkgs.nixlore.dev>
In-Reply-To: <411869@nixpkgs.nixlore.dev>
References: <411869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411869/commits/8644418c8dd158a0034546b3e2776ce7c40abb90
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../0001-hardcode-install_dir.patch           | 34 +++++++++++
 .../nv/nvidia-vaapi-driver/package.nix        | 58 +++++++++++++++++++
 .../0001-hardcode-install_dir.patch           | 34 -----------
 .../libraries/nvidia-vaapi-driver/default.nix | 58 -------------------
 pkgs/top-level/all-packages.nix               |  2 -
 5 files changed, 92 insertions(+), 94 deletions(-)
 create mode 100644 pkgs/by-name/nv/nvidia-vaapi-driver/0001-hardcode-install_dir.patch
 create mode 100644 pkgs/by-name/nv/nvidia-vaapi-driver/package.nix
 delete mode 100644 pkgs/development/libraries/nvidia-vaapi-driver/0001-hardcode-install_dir.patch
 delete mode 100644 pkgs/development/libraries/nvidia-vaapi-driver/default.nix

diff --git a/pkgs/by-name/nv/nvidia-vaapi-driver/0001-hardcode-install_dir.patch b/pkgs/by-name/nv/nvidia-vaapi-driver/0001-hardcode-install_dir.patch
new file mode 100644
index 000000000000..05de63806fb0
--- /dev/null
+++ b/pkgs/by-name/nv/nvidia-vaapi-driver/0001-hardcode-install_dir.patch
@@ -0,0 +1,34 @@
+From 4e8bd61c216969615a492043092bd8298dcd1410 Mon Sep 17 00:00:00 2001
+From: Nick Cao <nickcao@nichi.co>
+Date: Mon, 6 Nov 2023 09:33:45 -0500
+Subject: [PATCH] hardcode install_dir
+
+partially revert https://github.com/elFarto/nvidia-vaapi-driver/commit/60ab79608ae35bd929d3e1387d226547d18e6bed
+---
+ meson.build | 3 +--
+ 1 file changed, 1 insertion(+), 2 deletions(-)
+
+diff --git a/meson.build b/meson.build
+index 990c2b2..f5e63d7 100644
+--- a/meson.build
++++ b/meson.build
+@@ -71,7 +71,6 @@ if gst_codecs_deps.found()
+ endif
+ 
+ nvidia_incdir = include_directories('nvidia-include')
+-nvidia_install_dir = libva_deps.get_variable(pkgconfig: 'driverdir')
+ 
+ shared_library(
+     'nvidia_drv_video',
+@@ -80,7 +79,7 @@ shared_library(
+     dependencies: deps,
+     include_directories: nvidia_incdir,
+     install: true,
+-    install_dir: nvidia_install_dir,
++    install_dir: get_option('libdir') / 'dri',
+     gnu_symbol_visibility: 'hidden',
+ )
+ 
+-- 
+2.42.0
+
diff --git a/pkgs/by-name/nv/nvidia-vaapi-driver/package.nix b/pkgs/by-name/nv/nvidia-vaapi-driver/package.nix
new file mode 100644
index 000000000000..89eee7dbf8d5
--- /dev/null
+++ b/pkgs/by-name/nv/nvidia-vaapi-driver/package.nix
@@ -0,0 +1,58 @@
+{
+  stdenv,
+  fetchFromGitHub,
+  lib,
+  meson,
+  ninja,
+  pkg-config,
+  libdrm,
+  libGL,
+  gst_all_1,
+  nv-codec-headers-11,
+  libva,
+  addDriverRunpath,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "nvidia-vaapi-driver";
+  version = "0.0.13";
+
+  src = fetchFromGitHub {
+    owner = "elFarto";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "sha256-KeOg9VvPTqIo0qB+dcU915yTztvFxo1jJcHHpsmMmfk=";
+  };
+
+  patches = [
+    ./0001-hardcode-install_dir.patch
+  ];
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkg-config
+    addDriverRunpath
+  ];
+
+  buildInputs = [
+    libdrm
+    libGL
+    gst_all_1.gstreamer
+    gst_all_1.gst-plugins-bad
+    nv-codec-headers-11
+    libva
+  ];
+
+  postFixup = ''
+    addDriverRunpath "$out/lib/dri/nvidia_drv_video.so"
+  '';
+
+  meta = with lib; {
+    homepage = "https://github.com/elFarto/nvidia-vaapi-driver";
+    description = "VA-API implemention using NVIDIA's NVDEC";
+    changelog = "https://github.com/elFarto/nvidia-vaapi-driver/releases/tag/v${version}";
+    license = licenses.mit;
+    maintainers = with maintainers; [ nickcao ];
+  };
+}
diff --git a/pkgs/development/libraries/nvidia-vaapi-driver/0001-hardcode-install_dir.patch b/pkgs/development/libraries/nvidia-vaapi-driver/0001-hardcode-install_dir.patch
deleted file mode 100644
index 05de63806fb0..000000000000
--- a/pkgs/development/libraries/nvidia-vaapi-driver/0001-hardcode-install_dir.patch
+++ /dev/null
@@ -1,34 +0,0 @@
-From 4e8bd61c216969615a492043092bd8298dcd1410 Mon Sep 17 00:00:00 2001
-From: Nick Cao <nickcao@nichi.co>
-Date: Mon, 6 Nov 2023 09:33:45 -0500
-Subject: [PATCH] hardcode install_dir
-
-partially revert https://github.com/elFarto/nvidia-vaapi-driver/commit/60ab79608ae35bd929d3e1387d226547d18e6bed
----
- meson.build | 3 +--
- 1 file changed, 1 insertion(+), 2 deletions(-)
-
-diff --git a/meson.build b/meson.build
-index 990c2b2..f5e63d7 100644
---- a/meson.build
-+++ b/meson.build
-@@ -71,7 +71,6 @@ if gst_codecs_deps.found()
- endif
- 
- nvidia_incdir = include_directories('nvidia-include')
--nvidia_install_dir = libva_deps.get_variable(pkgconfig: 'driverdir')
- 
- shared_library(
-     'nvidia_drv_video',
-@@ -80,7 +79,7 @@ shared_library(
-     dependencies: deps,
-     include_directories: nvidia_incdir,
-     install: true,
--    install_dir: nvidia_install_dir,
-+    install_dir: get_option('libdir') / 'dri',
-     gnu_symbol_visibility: 'hidden',
- )
- 
--- 
-2.42.0
-
diff --git a/pkgs/development/libraries/nvidia-vaapi-driver/default.nix b/pkgs/development/libraries/nvidia-vaapi-driver/default.nix
deleted file mode 100644
index 89eee7dbf8d5..000000000000
--- a/pkgs/development/libraries/nvidia-vaapi-driver/default.nix
+++ /dev/null
@@ -1,58 +0,0 @@
-{
-  stdenv,
-  fetchFromGitHub,
-  lib,
-  meson,
-  ninja,
-  pkg-config,
-  libdrm,
-  libGL,
-  gst_all_1,
-  nv-codec-headers-11,
-  libva,
-  addDriverRunpath,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "nvidia-vaapi-driver";
-  version = "0.0.13";
-
-  src = fetchFromGitHub {
-    owner = "elFarto";
-    repo = pname;
-    rev = "v${version}";
-    sha256 = "sha256-KeOg9VvPTqIo0qB+dcU915yTztvFxo1jJcHHpsmMmfk=";
-  };
-
-  patches = [
-    ./0001-hardcode-install_dir.patch
-  ];
-
-  nativeBuildInputs = [
-    meson
-    ninja
-    pkg-config
-    addDriverRunpath
-  ];
-
-  buildInputs = [
-    libdrm
-    libGL
-    gst_all_1.gstreamer
-    gst_all_1.gst-plugins-bad
-    nv-codec-headers-11
-    libva
-  ];
-
-  postFixup = ''
-    addDriverRunpath "$out/lib/dri/nvidia_drv_video.so"
-  '';
-
-  meta = with lib; {
-    homepage = "https://github.com/elFarto/nvidia-vaapi-driver";
-    description = "VA-API implemention using NVIDIA's NVDEC";
-    changelog = "https://github.com/elFarto/nvidia-vaapi-driver/releases/tag/v${version}";
-    license = licenses.mit;
-    maintainers = with maintainers; [ nickcao ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7c5afa23f43c..03f93cb989f8 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9188,8 +9188,6 @@ with pkgs;
     nvidia-docker
     ;
 
-  nvidia-vaapi-driver = lib.hiPrio (callPackage ../development/libraries/nvidia-vaapi-driver { });
-
   nvidia-system-monitor-qt = libsForQt5.callPackage ../tools/system/nvidia-system-monitor-qt { };
 
   nvtopPackages = recurseIntoAttrs (import ../tools/system/nvtop { inherit callPackage stdenv; });
