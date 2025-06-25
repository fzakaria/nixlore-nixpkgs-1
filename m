From: "griffi-gh" <prasol258@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] directxtex: init at 2.0.7
Date: Wed, 25 Jun 2025 16:23:41 +0000
Message-ID: <419950.patch.2c5a978f9969@nixpkgs.nixlore.dev>
In-Reply-To: <419950@nixpkgs.nixlore.dev>
References: <419950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419950/commits/2c5a978f9969ce72ef85ca8a2f51736ed28bd285
X-GitHub-Login: griffi-gh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/di/directxtex/cmake.patch | 16 +++++
 pkgs/by-name/di/directxtex/package.nix | 95 ++++++++++++++++++++++++++
 2 files changed, 111 insertions(+)
 create mode 100644 pkgs/by-name/di/directxtex/cmake.patch
 create mode 100644 pkgs/by-name/di/directxtex/package.nix

diff --git a/pkgs/by-name/di/directxtex/cmake.patch b/pkgs/by-name/di/directxtex/cmake.patch
new file mode 100644
index 000000000000..26cdbc3fc4d8
--- /dev/null
+++ b/pkgs/by-name/di/directxtex/cmake.patch
@@ -0,0 +1,16 @@
+diff --git a/CMakeLists.txt b/CMakeLists.txt
+index 6dcb690..d71ccaf 100644
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -345,8 +345,9 @@ if(MINGW OR (NOT WIN32))
+     find_package(directxmath CONFIG REQUIRED)
+     target_link_libraries(${PROJECT_NAME} PUBLIC Microsoft::DirectXMath)
+ 
+-    find_package(directx-headers CONFIG REQUIRED)
+-    target_link_libraries(${PROJECT_NAME} PUBLIC Microsoft::DirectX-Headers)
++    find_package(PkgConfig REQUIRED)
++    pkg_check_modules(DIRECTXHEADERS REQUIRED DirectX-Headers)
++    target_link_libraries(${PROJECT_NAME} PUBLIC ${DIRECTXHEADERS_LIBRARIES})
+     target_compile_definitions(${PROJECT_NAME} PUBLIC USING_DIRECTX_HEADERS)
+ else()
+     find_package(directxmath CONFIG QUIET)
diff --git a/pkgs/by-name/di/directxtex/package.nix b/pkgs/by-name/di/directxtex/package.nix
new file mode 100644
index 000000000000..0fce6192e399
--- /dev/null
+++ b/pkgs/by-name/di/directxtex/package.nix
@@ -0,0 +1,95 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  fetchurl,
+
+  cmake,
+  ninja,
+  pkg-config,
+
+  directx-headers,
+  directxmath,
+
+  llvmPackages,
+  openexr,
+  libjpeg,
+  libpng,
+
+  withOpenMpSupport ? true, # Enable the use of OpenMP for software BC6H/BC7 compression
+  withOpenExrSupport ? true, # Build with OpenEXR support
+  withJpegSupport ? true, # Build with libjpeg support
+  withPngSupport ? true, # Build with libpng support
+}:
+let
+  sal-stub = stdenv.mkDerivation {
+    name = "sal-stub";
+    src = fetchurl {
+      url = "https://raw.githubusercontent.com/dotnet/corert/9d8bd29a71f68941aaa2c00e9c9a0eed86cafa10/src/Native/inc/unix/sal.h";
+      hash = "sha256-u56nwdBc38EKF/6A2Hp80WDBBjx+X6CJzWQFwxxhChs=";
+    };
+    dontUnpack = true;
+    dontBuild = true;
+    installPhase = ''
+      mkdir -p $out/include
+      cp $src $out/include/sal.h
+    '';
+  };
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "directxtex";
+  version = "2.0.7"; # DIRECTXTEX_VERSION in CMakeLists.txt
+
+  src = fetchFromGitHub {
+    owner = "microsoft";
+    repo = "DirectXTex";
+    tag = "mar2025";
+    hash = "sha256-7XAQePWFkErUkfrMZ3bx3oE5KjPAlSyMc0orCHSBUgE=";
+  };
+
+  patches = [
+    ./cmake.patch
+  ];
+
+  nativeBuildInputs = [
+    cmake
+    ninja
+    pkg-config
+  ];
+
+  buildInputs =
+    [
+      directx-headers
+      directxmath
+      sal-stub
+    ]
+    ++ lib.optionals withOpenMpSupport [ llvmPackages.openmp ]
+    ++ lib.optionals withOpenExrSupport [ openexr ]
+    ++ lib.optionals withJpegSupport [ libjpeg ]
+    ++ lib.optionals withPngSupport [ libpng ];
+
+  cmakeFlags = [
+    # Build tex command-line tools.
+    # "Command-line tool is only supported for Win32 currently"
+    # See: https://github.com/microsoft/DirectXTex/pull/208
+    (lib.cmakeBool "BUILD_TOOLS" false)
+    # Build DirectXTex as a shared library
+    (lib.cmakeBool "BUILD_SHARED_LIBS" true)
+    # (lib.cmakeBool "BUILD_DX11" false)
+    # (lib.cmakeBool "BUILD_DX12" false)
+    (lib.cmakeBool "BC_USE_OPENMP" withOpenMpSupport)
+    (lib.cmakeBool "ENABLE_OPENEXR_SUPPORT" withOpenExrSupport)
+    (lib.cmakeBool "ENABLE_LIBJPEG_SUPPORT" withJpegSupport)
+    (lib.cmakeBool "ENABLE_LIBPNG_SUPPORT" withPngSupport)
+    (lib.cmakeFeature "CMAKE_CXX_FLAGS" "-I${directx-headers}/include/wsl/stubs")
+  ];
+
+  meta = {
+    description = "DirectX Texture Library";
+    homepage = "https://github.com/microsoft/DirectXTex";
+    changelog = "https://github.com/microsoft/DirectXTex/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ griffi-gh ];
+    platforms = lib.platforms.all;
+  };
+})
