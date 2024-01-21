From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] libplacebo_5, vulkan-volk: move to by-name
Date: Sun, 21 Jan 2024 09:50:24 +0000
Message-ID: <282536.patch.099029fae624@nixpkgs.nixlore.dev>
In-Reply-To: <282536@nixpkgs.nixlore.dev>
References: <282536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282536/commits/099029fae624c17068a72172f5b09fe71eec4152
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes the pkgs/by-name check
---
 pkgs/by-name/li/libplacebo_5/package.nix      | 77 +++++++++++++++++++
 pkgs/by-name/vu/vulkan-volk/package.nix       | 26 +++++++
 pkgs/development/libraries/libplacebo/5.nix   | 77 -------------------
 .../libraries/vulkan-volk/default.nix         | 26 -------
 pkgs/top-level/all-packages.nix               |  2 -
 5 files changed, 103 insertions(+), 105 deletions(-)
 create mode 100644 pkgs/by-name/li/libplacebo_5/package.nix
 create mode 100644 pkgs/by-name/vu/vulkan-volk/package.nix
 delete mode 100644 pkgs/development/libraries/libplacebo/5.nix
 delete mode 100644 pkgs/development/libraries/vulkan-volk/default.nix

diff --git a/pkgs/by-name/li/libplacebo_5/package.nix b/pkgs/by-name/li/libplacebo_5/package.nix
new file mode 100644
index 000000000000..f307a869e940
--- /dev/null
+++ b/pkgs/by-name/li/libplacebo_5/package.nix
@@ -0,0 +1,77 @@
+{ lib
+, stdenv
+, fetchFromGitLab
+, meson
+, ninja
+, pkg-config
+, python3Packages
+, vulkan-headers
+, vulkan-loader
+, shaderc
+, lcms2
+, libGL
+, libX11
+, libunwind
+, libdovi
+}:
+
+stdenv.mkDerivation rec {
+  pname = "libplacebo";
+  version = "5.264.1";
+
+  src = fetchFromGitLab {
+    domain = "code.videolan.org";
+    owner = "videolan";
+    repo = pname;
+    rev = "v${version}";
+    hash = "sha256-YEefuEfJURi5/wswQKskA/J1UGzessQQkBpltJ0Spq8=";
+  };
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkg-config
+    vulkan-headers
+    python3Packages.jinja2
+    python3Packages.glad2
+  ];
+
+  buildInputs = [
+    vulkan-loader
+    shaderc
+    lcms2
+    libGL
+    libX11
+    libunwind
+    libdovi
+  ];
+
+  mesonFlags = with lib; [
+    (mesonOption "vulkan-registry" "${vulkan-headers}/share/vulkan/registry/vk.xml")
+    (mesonBool "demos" false) # Don't build and install the demo programs
+    (mesonEnable "d3d11" false) # Disable the Direct3D 11 based renderer
+    (mesonEnable "glslang" false) # rely on shaderc for GLSL compilation instead
+  ] ++ optionals stdenv.isDarwin [
+    (mesonEnable "unwind" false) # libplacebo doesn’t build with `darwin.libunwind`
+  ];
+
+  postPatch = ''
+    substituteInPlace meson.build \
+      --replace 'python_env.append' '#'
+  '';
+
+  meta = with lib; {
+    description = "Reusable library for GPU-accelerated video/image rendering primitives";
+    longDescription = ''
+      Reusable library for GPU-accelerated image/view processing primitives and
+      shaders, as well a batteries-included, extensible, high-quality rendering
+      pipeline (similar to mpv's vo_gpu). Supports Vulkan, OpenGL and Metal (via
+      MoltenVK).
+    '';
+    homepage = "https://code.videolan.org/videolan/libplacebo";
+    changelog = "https://code.videolan.org/videolan/libplacebo/-/tags/v${version}";
+    license = licenses.lgpl21Plus;
+    maintainers = with maintainers; [ primeos tadeokondrak ];
+    platforms = platforms.all;
+  };
+}
diff --git a/pkgs/by-name/vu/vulkan-volk/package.nix b/pkgs/by-name/vu/vulkan-volk/package.nix
new file mode 100644
index 000000000000..1164fd2921e2
--- /dev/null
+++ b/pkgs/by-name/vu/vulkan-volk/package.nix
@@ -0,0 +1,26 @@
+{ lib, stdenv, fetchFromGitHub, cmake, vulkan-headers }:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "volk";
+  version = "1.3.275.0";
+
+  src = fetchFromGitHub {
+    owner = "zeux";
+    repo = "volk";
+    rev = "vulkan-sdk-${finalAttrs.version}";
+    hash = "sha256-uTjLgJMGN8nOVhVIl/GNhO2jXe9ebhc9vzAwCDwfuf4=";
+  };
+
+  nativeBuildInputs = [ cmake ];
+  buildInputs = [ vulkan-headers ];
+
+  cmakeFlags = ["-DVOLK_INSTALL=1"];
+
+  meta = with lib; {
+    description = " Meta loader for Vulkan API";
+    homepage = "https://github.com/zeux/volk";
+    platforms = platforms.all;
+    license = licenses.mit;
+    maintainers = with maintainers; [ k900 ];
+  };
+})
diff --git a/pkgs/development/libraries/libplacebo/5.nix b/pkgs/development/libraries/libplacebo/5.nix
deleted file mode 100644
index f307a869e940..000000000000
--- a/pkgs/development/libraries/libplacebo/5.nix
+++ /dev/null
@@ -1,77 +0,0 @@
-{ lib
-, stdenv
-, fetchFromGitLab
-, meson
-, ninja
-, pkg-config
-, python3Packages
-, vulkan-headers
-, vulkan-loader
-, shaderc
-, lcms2
-, libGL
-, libX11
-, libunwind
-, libdovi
-}:
-
-stdenv.mkDerivation rec {
-  pname = "libplacebo";
-  version = "5.264.1";
-
-  src = fetchFromGitLab {
-    domain = "code.videolan.org";
-    owner = "videolan";
-    repo = pname;
-    rev = "v${version}";
-    hash = "sha256-YEefuEfJURi5/wswQKskA/J1UGzessQQkBpltJ0Spq8=";
-  };
-
-  nativeBuildInputs = [
-    meson
-    ninja
-    pkg-config
-    vulkan-headers
-    python3Packages.jinja2
-    python3Packages.glad2
-  ];
-
-  buildInputs = [
-    vulkan-loader
-    shaderc
-    lcms2
-    libGL
-    libX11
-    libunwind
-    libdovi
-  ];
-
-  mesonFlags = with lib; [
-    (mesonOption "vulkan-registry" "${vulkan-headers}/share/vulkan/registry/vk.xml")
-    (mesonBool "demos" false) # Don't build and install the demo programs
-    (mesonEnable "d3d11" false) # Disable the Direct3D 11 based renderer
-    (mesonEnable "glslang" false) # rely on shaderc for GLSL compilation instead
-  ] ++ optionals stdenv.isDarwin [
-    (mesonEnable "unwind" false) # libplacebo doesn’t build with `darwin.libunwind`
-  ];
-
-  postPatch = ''
-    substituteInPlace meson.build \
-      --replace 'python_env.append' '#'
-  '';
-
-  meta = with lib; {
-    description = "Reusable library for GPU-accelerated video/image rendering primitives";
-    longDescription = ''
-      Reusable library for GPU-accelerated image/view processing primitives and
-      shaders, as well a batteries-included, extensible, high-quality rendering
-      pipeline (similar to mpv's vo_gpu). Supports Vulkan, OpenGL and Metal (via
-      MoltenVK).
-    '';
-    homepage = "https://code.videolan.org/videolan/libplacebo";
-    changelog = "https://code.videolan.org/videolan/libplacebo/-/tags/v${version}";
-    license = licenses.lgpl21Plus;
-    maintainers = with maintainers; [ primeos tadeokondrak ];
-    platforms = platforms.all;
-  };
-}
diff --git a/pkgs/development/libraries/vulkan-volk/default.nix b/pkgs/development/libraries/vulkan-volk/default.nix
deleted file mode 100644
index 1164fd2921e2..000000000000
--- a/pkgs/development/libraries/vulkan-volk/default.nix
+++ /dev/null
@@ -1,26 +0,0 @@
-{ lib, stdenv, fetchFromGitHub, cmake, vulkan-headers }:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "volk";
-  version = "1.3.275.0";
-
-  src = fetchFromGitHub {
-    owner = "zeux";
-    repo = "volk";
-    rev = "vulkan-sdk-${finalAttrs.version}";
-    hash = "sha256-uTjLgJMGN8nOVhVIl/GNhO2jXe9ebhc9vzAwCDwfuf4=";
-  };
-
-  nativeBuildInputs = [ cmake ];
-  buildInputs = [ vulkan-headers ];
-
-  cmakeFlags = ["-DVOLK_INSTALL=1"];
-
-  meta = with lib; {
-    description = " Meta loader for Vulkan API";
-    homepage = "https://github.com/zeux/volk";
-    platforms = platforms.all;
-    license = licenses.mit;
-    maintainers = with maintainers; [ k900 ];
-  };
-})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 66d25d7a6c16..12277b1bb7f0 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -23358,7 +23358,6 @@ with pkgs;
     inherit (darwin.apple_sdk.frameworks) Foundation;
   };
 
-  libplacebo_5 = callPackage ../development/libraries/libplacebo/5.nix { };
   libplacebo = callPackage ../development/libraries/libplacebo { };
 
   libpng = callPackage ../development/libraries/libpng { };
@@ -25525,7 +25524,6 @@ with pkgs;
   vulkan-tools-lunarg = callPackage ../tools/graphics/vulkan-tools-lunarg { };
   vulkan-utility-libraries = callPackage ../development/libraries/vulkan-utility-libraries { };
   vulkan-validation-layers = callPackage ../development/tools/vulkan-validation-layers { };
-  vulkan-volk = callPackage ../development/libraries/vulkan-volk { };
 
   vxl = callPackage ../development/libraries/vxl { };
 
