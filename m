From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] intel-compute-runtime-legacy1: init at 24.35.30872.32
Date: Mon, 30 Dec 2024 13:56:03 +0000
Message-ID: <369403.patch.d18f6273a9fa@nixpkgs.nixlore.dev>
In-Reply-To: <369403@nixpkgs.nixlore.dev>
References: <369403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369403/commits/d18f6273a9fa7efc2aea948e3d724be4d868b3ee
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is the latest release track  of the compute runtime that supports
Gen8, Gen9 and Gen11 GPUs.

(cherry picked from commit 264fe7518c75b6c98b069d530c2eaa636aafe546)
---
 .../intel-compute-runtime-legacy1/package.nix | 91 +++++++++++++++++++
 1 file changed, 91 insertions(+)
 create mode 100644 pkgs/by-name/in/intel-compute-runtime-legacy1/package.nix

diff --git a/pkgs/by-name/in/intel-compute-runtime-legacy1/package.nix b/pkgs/by-name/in/intel-compute-runtime-legacy1/package.nix
new file mode 100644
index 000000000000..d72718ba79df
--- /dev/null
+++ b/pkgs/by-name/in/intel-compute-runtime-legacy1/package.nix
@@ -0,0 +1,91 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  pkg-config,
+  intel-gmmlib,
+  intel-graphics-compiler,
+  level-zero,
+  libva,
+  gitUpdater,
+}:
+
+let
+  inherit (lib) cmakeBool;
+in
+stdenv.mkDerivation rec {
+  # https://github.com/intel/compute-runtime/blob/master/LEGACY_PLATFORMS.md
+  pname = "intel-compute-runtime-legacy1";
+  version = "24.35.30872.32"; # 24.35.30872.x is the last series to support Gen8, Gen9 and Gen11 GPU support
+
+  src = fetchFromGitHub {
+    owner = "intel";
+    repo = "compute-runtime";
+    rev = version;
+    hash = "sha256-POImMopbrhVXuSx2MQ9mwPNKQx7BljyikKhu6M4hZME=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+  ];
+
+  buildInputs = [
+    intel-gmmlib
+    intel-graphics-compiler
+    libva
+    level-zero
+  ];
+
+  cmakeFlags = [
+    "-DSKIP_UNIT_TESTS=1"
+    "-DIGC_DIR=${intel-graphics-compiler}"
+    "-DOCL_ICD_VENDORDIR=${placeholder "out"}/etc/OpenCL/vendors"
+    # The install script assumes this path is relative to CMAKE_INSTALL_PREFIX
+    "-DCMAKE_INSTALL_LIBDIR=lib"
+    (cmakeBool "NEO_LEGACY_PLATFORMS_SUPPORT" true)
+  ];
+
+  outputs = [
+    "out"
+    "drivers"
+  ];
+
+  # causes redefinition of _FORTIFY_SOURCE
+  hardeningDisable = [ "fortify3" ];
+
+  postInstall = ''
+    # Avoid clash with intel-ocl
+    mv $out/etc/OpenCL/vendors/intel.icd $out/etc/OpenCL/vendors/intel-neo.icd
+
+    mkdir -p $drivers/lib
+    mv -t $drivers/lib $out/lib/libze_intel*
+  '';
+
+  postFixup = ''
+    patchelf --set-rpath ${
+      lib.makeLibraryPath [
+        intel-gmmlib
+        intel-graphics-compiler
+        libva
+        stdenv.cc.cc
+      ]
+    } \
+      $out/lib/intel-opencl/libigdrcl.so
+  '';
+
+  passthru.updateScript = gitUpdater {
+    rev-prefix = "24.35.30872.";
+  };
+
+  meta = with lib; {
+    description = "Intel Graphics Compute Runtime for OpenCL with support for Gen8, Gen9 and Gen11 GPUs.d";
+    mainProgram = "ocloc";
+    homepage = "https://github.com/intel/compute-runtime";
+    changelog = "https://github.com/intel/compute-runtime/releases/tag/${version}";
+    license = licenses.mit;
+    platforms = [ "x86_64-linux" ];
+    maintainers = with maintainers; [ fleaz ];
+  };
+}
