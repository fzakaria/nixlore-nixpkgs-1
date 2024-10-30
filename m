From: "wxt" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] zfp: move to by-name
Date: Wed, 30 Oct 2024 10:22:14 +0000
Message-ID: <352340.patch.a6cba048e660@nixpkgs.nixlore.dev>
In-Reply-To: <352340@nixpkgs.nixlore.dev>
References: <352340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352340/commits/a6cba048e6604a404ba421bf8731a14a94c153ab
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zf/zfp/package.nix        | 57 ++++++++++++++++++++++++++
 pkgs/tools/compression/zfp/default.nix | 57 --------------------------
 pkgs/top-level/all-packages.nix        |  2 -
 3 files changed, 57 insertions(+), 59 deletions(-)
 create mode 100644 pkgs/by-name/zf/zfp/package.nix
 delete mode 100644 pkgs/tools/compression/zfp/default.nix

diff --git a/pkgs/by-name/zf/zfp/package.nix b/pkgs/by-name/zf/zfp/package.nix
new file mode 100644
index 000000000000..8df75d48eb56
--- /dev/null
+++ b/pkgs/by-name/zf/zfp/package.nix
@@ -0,0 +1,57 @@
+{ cmake, cudatoolkit, fetchFromGitHub, gfortran, lib, llvmPackages, python3Packages, stdenv
+, config
+, enableCfp ? true
+, enableCuda ? config.cudaSupport
+, enableFortran ? builtins.elem stdenv.hostPlatform.system gfortran.meta.platforms
+, enableOpenMP ? true
+, enablePython ? true
+, enableUtilities ? true }:
+
+stdenv.mkDerivation rec {
+  pname = "zfp";
+  version = "1.0.1";
+
+  src = fetchFromGitHub {
+    owner = "LLNL";
+    repo = "zfp";
+    rev = version;
+    sha256 = "sha256-iZxA4lIviZQgaeHj6tEQzEFSKocfgpUyf4WvUykb9qk=";
+  };
+
+  nativeBuildInputs = [ cmake ];
+
+  buildInputs = lib.optional enableCuda cudatoolkit
+    ++ lib.optional enableFortran gfortran
+    ++ lib.optional enableOpenMP llvmPackages.openmp
+    ++ lib.optionals enablePython (with python3Packages; [ cython numpy python ]);
+
+  # compile CUDA code for all extant GPUs so the binary will work with any GPU
+  # and driver combination. to be ultimately solved upstream:
+  # https://github.com/LLNL/zfp/issues/178
+  # NB: not in cmakeFlags due to https://github.com/NixOS/nixpkgs/issues/114044
+  preConfigure = lib.optionalString enableCuda ''
+    cmakeFlagsArray+=(
+      "-DCMAKE_CUDA_FLAGS=-gencode=arch=compute_52,code=sm_52 -gencode=arch=compute_60,code=sm_60 -gencode=arch=compute_61,code=sm_61 -gencode=arch=compute_70,code=sm_70 -gencode=arch=compute_75,code=sm_75 -gencode=arch=compute_80,code=sm_80 -gencode=arch=compute_86,code=sm_86 -gencode=arch=compute_87,code=sm_87 -gencode=arch=compute_86,code=compute_86"
+    )
+  '';
+
+  cmakeFlags = [
+  ] ++ lib.optional enableCfp "-DBUILD_CFP=ON"
+    ++ lib.optional enableCuda "-DZFP_WITH_CUDA=ON"
+    ++ lib.optional enableFortran "-DBUILD_ZFORP=ON"
+    ++ lib.optional enableOpenMP "-DZFP_WITH_OPENMP=ON"
+    ++ lib.optional enablePython "-DBUILD_ZFPY=ON"
+    ++ ([ "-DBUILD_UTILITIES=${if enableUtilities then "ON" else "OFF"}" ]);
+
+  doCheck = true;
+
+  meta = with lib; {
+    homepage = "https://computing.llnl.gov/projects/zfp";
+    description = "Library for random-access compression of floating-point arrays";
+    license = licenses.bsd3;
+    maintainers = [ maintainers.spease ];
+    # 64-bit only
+    platforms = platforms.aarch64 ++ platforms.x86_64;
+    mainProgram = "zfp";
+  };
+}
diff --git a/pkgs/tools/compression/zfp/default.nix b/pkgs/tools/compression/zfp/default.nix
deleted file mode 100644
index 8df75d48eb56..000000000000
--- a/pkgs/tools/compression/zfp/default.nix
+++ /dev/null
@@ -1,57 +0,0 @@
-{ cmake, cudatoolkit, fetchFromGitHub, gfortran, lib, llvmPackages, python3Packages, stdenv
-, config
-, enableCfp ? true
-, enableCuda ? config.cudaSupport
-, enableFortran ? builtins.elem stdenv.hostPlatform.system gfortran.meta.platforms
-, enableOpenMP ? true
-, enablePython ? true
-, enableUtilities ? true }:
-
-stdenv.mkDerivation rec {
-  pname = "zfp";
-  version = "1.0.1";
-
-  src = fetchFromGitHub {
-    owner = "LLNL";
-    repo = "zfp";
-    rev = version;
-    sha256 = "sha256-iZxA4lIviZQgaeHj6tEQzEFSKocfgpUyf4WvUykb9qk=";
-  };
-
-  nativeBuildInputs = [ cmake ];
-
-  buildInputs = lib.optional enableCuda cudatoolkit
-    ++ lib.optional enableFortran gfortran
-    ++ lib.optional enableOpenMP llvmPackages.openmp
-    ++ lib.optionals enablePython (with python3Packages; [ cython numpy python ]);
-
-  # compile CUDA code for all extant GPUs so the binary will work with any GPU
-  # and driver combination. to be ultimately solved upstream:
-  # https://github.com/LLNL/zfp/issues/178
-  # NB: not in cmakeFlags due to https://github.com/NixOS/nixpkgs/issues/114044
-  preConfigure = lib.optionalString enableCuda ''
-    cmakeFlagsArray+=(
-      "-DCMAKE_CUDA_FLAGS=-gencode=arch=compute_52,code=sm_52 -gencode=arch=compute_60,code=sm_60 -gencode=arch=compute_61,code=sm_61 -gencode=arch=compute_70,code=sm_70 -gencode=arch=compute_75,code=sm_75 -gencode=arch=compute_80,code=sm_80 -gencode=arch=compute_86,code=sm_86 -gencode=arch=compute_87,code=sm_87 -gencode=arch=compute_86,code=compute_86"
-    )
-  '';
-
-  cmakeFlags = [
-  ] ++ lib.optional enableCfp "-DBUILD_CFP=ON"
-    ++ lib.optional enableCuda "-DZFP_WITH_CUDA=ON"
-    ++ lib.optional enableFortran "-DBUILD_ZFORP=ON"
-    ++ lib.optional enableOpenMP "-DZFP_WITH_OPENMP=ON"
-    ++ lib.optional enablePython "-DBUILD_ZFPY=ON"
-    ++ ([ "-DBUILD_UTILITIES=${if enableUtilities then "ON" else "OFF"}" ]);
-
-  doCheck = true;
-
-  meta = with lib; {
-    homepage = "https://computing.llnl.gov/projects/zfp";
-    description = "Library for random-access compression of floating-point arrays";
-    license = licenses.bsd3;
-    maintainers = [ maintainers.spease ];
-    # 64-bit only
-    platforms = platforms.aarch64 ++ platforms.x86_64;
-    mainProgram = "zfp";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 92bc0ac82acb..cd9757483871 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13973,8 +13973,6 @@ with pkgs;
 
   zet = callPackage ../tools/text/zet { };
 
-  zfp = callPackage ../tools/compression/zfp { };
-
   zfs-autobackup = callPackage ../tools/backup/zfs-autobackup { };
 
   zfsbackup = callPackage ../tools/backup/zfsbackup { };
