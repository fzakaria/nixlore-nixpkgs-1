From: "GueLaKais" <koroyeldiores@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libFreeImage: init at 0-unstable-2024-11-28
Date: Mon, 19 May 2025 11:07:55 +0000
Message-ID: <408683.patch.d7ef20ce9940@nixpkgs.nixlore.dev>
In-Reply-To: <408683@nixpkgs.nixlore.dev>
References: <408683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408683/commits/d7ef20ce9940a3478f3b12af08539197456548a2
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libFreeImage/package.nix | 85 ++++++++++++++++++++++++
 1 file changed, 85 insertions(+)
 create mode 100644 pkgs/by-name/li/libFreeImage/package.nix

diff --git a/pkgs/by-name/li/libFreeImage/package.nix b/pkgs/by-name/li/libFreeImage/package.nix
new file mode 100644
index 000000000000..ce38903e1144
--- /dev/null
+++ b/pkgs/by-name/li/libFreeImage/package.nix
@@ -0,0 +1,85 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  pkg-config,
+  libjpeg,
+  libpng,
+  libtiff,
+  libwebp,
+  openexr,
+  zlib,
+  libraw,
+  openjpeg,
+  jxrlib,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "libfreeimage";
+  version = "0-unstable-2024-11-28";
+
+  src = fetchFromGitHub {
+    owner = "WohlSoft";
+    repo = "libFreeImage";
+    rev = "2666dee8132384885dd501a6a6db1bd86016ce0e";
+    hash = "sha256-aLIDhAMSE9ESepWeEOPFu6Ry2WSiS9M43GXOKuTcft8=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+  ];
+
+  buildInputs = [
+    libjpeg
+    libpng
+    libtiff
+    libwebp
+    openexr
+    zlib
+    libraw
+    openjpeg
+    jxrlib
+  ];
+
+  # Disable treating warnings as errors
+  NIX_CFLAGS_COMPILE = "-Wno-error -Wno-format -Wno-format-security -fpermissive";
+
+  cmakeFlags = [
+    "-DBUILD_SHARED_LIBS=ON"
+    "-DFREEIMAGE_DYNAMIC_C_RUNTIME=ON"
+  ];
+
+  # More thorough patching of build files
+  preConfigure = ''
+    # Find and modify CMakeLists.txt to remove -Werror flags
+    find . -name CMakeLists.txt -exec sed -i 's/-Werror//g' {} \;
+    find . -name "*.cmake" -exec sed -i 's/-Werror//g' {} \;
+
+    # Add compiler flags to disable warnings as errors
+    echo 'add_compile_options(-Wno-error -Wno-format -Wno-format-security -fpermissive)' >> CMakeLists.txt
+
+    # If there's a specific compiler flags setup file, modify it
+    if [ -f CMake/CompilerFlags.cmake ]; then
+      sed -i 's/add_compile_options(-Werror)//g' CMake/CompilerFlags.cmake
+      echo 'add_compile_options(-Wno-error -Wno-format -Wno-format-security -fpermissive)' >> CMake/CompilerFlags.cmake
+    fi
+  '';
+
+  meta = {
+    description = "Open source library to work with graphical file formats";
+    longDescription = ''
+      FreeImage is an Open Source library project for developers who would like
+      to support popular graphics image formats like PNG, BMP, JPEG, TIFF and
+      others as needed by today's multimedia applications. FreeImage is easy to
+      use, fast, multithreading safe, compatible with all 32-bit or 64-bit
+      versions of Windows, and cross-platform (works both with Linux and Mac
+      OS X).
+    '';
+    homepage = "https://github.com/WohlSoft/libFreeImage";
+    license = lib.licenses.gpl3Plus;
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [ guelakais ];
+  };
+})
