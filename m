From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] intel-graphics-compiler: 1.0.17384.11 ->2.8.3, minor cleanup
Date: Fri, 21 Mar 2025 02:13:26 +0000
Message-ID: <391718.patch.d355071566ce@nixpkgs.nixlore.dev>
In-Reply-To: <391718@nixpkgs.nixlore.dev>
References: <391718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391718/commits/d355071566ce1ff564f1fa3db919136ca2f5782f
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../in/intel-graphics-compiler/package.nix    | 31 +++++++++----------
 1 file changed, 15 insertions(+), 16 deletions(-)

diff --git a/pkgs/by-name/in/intel-graphics-compiler/package.nix b/pkgs/by-name/in/intel-graphics-compiler/package.nix
index 851e5bac3bb5..b8e63635ac24 100644
--- a/pkgs/by-name/in/intel-graphics-compiler/package.nix
+++ b/pkgs/by-name/in/intel-graphics-compiler/package.nix
@@ -22,24 +22,33 @@ let
   vc_intrinsics_src = fetchFromGitHub {
     owner = "intel";
     repo = "vc-intrinsics";
-    rev = "v0.19.0";
-    hash = "sha256-vOK7xfOR+aDpdGd8oOFLJc1Ct1S5BCJmLN6Ubn5wlkQ=";
+    rev = "v0.22.1";
+    hash = "sha256-dSK+kNEZoF4bBx24S0No9aZLZiHK0U9TR1jRyEBL+2U=";
   };
 
   inherit (llvmPackages_14) lld llvm;
   inherit (if buildWithPatches then opencl-clang else llvmPackages_14) clang libclang;
   spirv-llvm-translator' = spirv-llvm-translator.override { inherit llvm; };
-in
 
+  # Handholding the braindead build script
+  # cmake requires an absolute path
+  prebuilds = runCommandLocal "igc-cclang-prebuilds" { } ''
+    mkdir $out
+    ln -s ${clang}/bin/clang $out/
+    ln -s ${opencl-clang}/lib/* $out/
+    ln -s ${lib.getLib libclang}/lib/clang/${lib.getVersion clang}/include/opencl-c.h $out/
+    ln -s ${lib.getLib libclang}/lib/clang/${lib.getVersion clang}/include/opencl-c-base.h $out/
+  '';
+in
 stdenv.mkDerivation rec {
   pname = "intel-graphics-compiler";
-  version = "1.0.17384.11";
+  version = "2.8.3";
 
   src = fetchFromGitHub {
     owner = "intel";
     repo = "intel-graphics-compiler";
-    rev = "igc-${version}";
-    hash = "sha256-O4uMaPauRv2aMgM2B7XdzCcjI5JghsjX5XbkeloLyck=";
+    tag = "v${version}";
+    hash = "sha256-1YzvzVmMW5s4keQfa7r6xfyVg7RWSdKNgBtdTN6SADg=";
   };
 
   postPatch = ''
@@ -77,16 +86,6 @@ stdenv.mkDerivation rec {
   # testing is done via intel-compute-runtime
   doCheck = false;
 
-  # Handholding the braindead build script
-  # cmake requires an absolute path
-  prebuilds = runCommandLocal "igc-cclang-prebuilds" { } ''
-    mkdir $out
-    ln -s ${clang}/bin/clang $out/
-    ln -s ${opencl-clang}/lib/* $out/
-    ln -s ${lib.getLib libclang}/lib/clang/${lib.getVersion clang}/include/opencl-c.h $out/
-    ln -s ${lib.getLib libclang}/lib/clang/${lib.getVersion clang}/include/opencl-c-base.h $out/
-  '';
-
   cmakeFlags = [
     "-DVC_INTRINSICS_SRC=${vc_intrinsics_src}"
     "-DCCLANG_BUILD_PREBUILDS=ON"
