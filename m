From: "Madoura" <madouura@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] ucc: add rocm support
Date: Mon, 16 Oct 2023 03:01:33 +0000
Message-ID: <261315.patch.d390a1bf6869@nixpkgs.nixlore.dev>
In-Reply-To: <261315@nixpkgs.nixlore.dev>
References: <261315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261315/commits/d390a1bf6869c48cbc393aae58865c425315c1ab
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
index 89b443322e8f..8c52fbf39464 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12449,6 +12449,18 @@ with pkgs;
 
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
