From: "Madoura" <madouura@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] ucc: add rocm support
Date: Sun, 15 Oct 2023 05:31:44 +0000
Message-ID: <261155.patch.fe1fb0aac46e@nixpkgs.nixlore.dev>
In-Reply-To: <261155@nixpkgs.nixlore.dev>
References: <261155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261155/commits/fe1fb0aac46ea3bf0d5e2578605afdd439976657
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/ucc/default.nix | 19 ++++++++++++++++---
 pkgs/top-level/all-packages.nix            | 12 ++++++++++++
 2 files changed, 28 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/ucc/default.nix b/pkgs/development/libraries/ucc/default.nix
index a92c6bea37d7..e3d5f4e3f76d 100644
--- a/pkgs/development/libraries/ucc/default.nix
+++ b/pkgs/development/libraries/ucc/default.nix
@@ -2,12 +2,22 @@
 , config
 , enableCuda ? config.cudaSupport
 , cudatoolkit
+, enableRocm ? false
+, symlinkJoin
+, rocmPackages
 , enableAvx ? stdenv.hostPlatform.avxSupport
 , enableSse41 ? stdenv.hostPlatform.sse4_1Support
 , enableSse42 ? stdenv.hostPlatform.sse4_2Support
 } :
 
-stdenv.mkDerivation rec {
+let
+  rocmList = with rocmPackages; [ rocm-core rocm-thunk rocm-runtime rocm-device-libs clr ];
+
+  rocm = symlinkJoin {
+    name = "rocm";
+    paths = rocmList;
+  };
+in stdenv.mkDerivation rec {
   pname = "ucc";
   version = "1.2.0";
 
@@ -23,6 +33,7 @@ stdenv.mkDerivation rec {
   enableParallelBuilding = true;
 
   postPatch = ''
+    patchShebangs cuda_lt.sh
 
     for comp in $(find src/components -name Makefile.am); do
       substituteInPlace $comp \
@@ -36,13 +47,15 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [ libtool automake autoconf ];
   buildInputs = [ ucx ]
-    ++ lib.optional enableCuda cudatoolkit;
+    ++ lib.optional enableCuda cudatoolkit
+    ++ lib.optionals enableRocm rocmList;
 
   configureFlags = [ ]
    ++ lib.optional enableSse41 "--with-sse41"
    ++ lib.optional enableSse42 "--with-sse42"
    ++ lib.optional enableAvx "--with-avx"
-   ++ lib.optional enableCuda "--with-cuda=${cudatoolkit}";
+   ++ lib.optionals enableCuda [ "--with-cuda=${cudatoolkit}" "--with-ucx=${lib.getDev ucx}" "--with-ucx-libdir=${ucx}/lib" ]
+   ++ lib.optionals enableRocm [ "--with-rocm=${rocm}" "--with-ucx=${lib.getDev ucx}" "--with-ucx-libdir=${ucx}/lib" ];
 
   postInstall = ''
     find $out/lib/ -name "*.la" -exec rm -f \{} \;
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 36a06d6c2389..fc54104d3ddb 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12451,6 +12451,18 @@ with pkgs;
 
   ucc = callPackage ../development/libraries/ucc { };
 
+  ucc-cuda = ucc.override {
+    enableCuda = true;
+    enableRocm = false;
+    ucx = ucx-cuda;
+  };
+
+  ucc-rocm = ucc.override {
+    enableCuda = false;
+    enableRocm = true;
+    ucx = ucx-rocm;
+  };
+
   ucx = callPackage ../development/libraries/ucx { };
 
   ucx-cuda = ucx.override {
