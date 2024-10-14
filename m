From: "Lutz Berger" <lutz.berger@airbus.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] umdoc: 0.3.0-2 -> 0.3.0-3
Date: Mon, 14 Oct 2024 05:39:03 +0000
Message-ID: <348445.patch.e4e147f8271f@nixpkgs.nixlore.dev>
In-Reply-To: <348445@nixpkgs.nixlore.dev>
References: <348445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348445/commits/e4e147f8271f682767ca0059c73b1e439c5f049d
X-GitHub-Login: lutzberger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/um/umdoc/package.nix | 39 ++++++++++++++++++-------------
 1 file changed, 23 insertions(+), 16 deletions(-)

diff --git a/pkgs/by-name/um/umdoc/package.nix b/pkgs/by-name/um/umdoc/package.nix
index c760f13db291..1c545c3536a6 100644
--- a/pkgs/by-name/um/umdoc/package.nix
+++ b/pkgs/by-name/um/umdoc/package.nix
@@ -1,27 +1,34 @@
-{ 
+{
   stdenv,
   cmake,
-  texliveFull
-  }:
+  texliveFull,
+  fetchFromGitHub,
+}:
 
-stdenv.mkDerivation {
+stdenv.mkDerivation rec {
   name = "umdoc";
-  version = "0.3.0-2";
-  src = fetchGit {
-	url = "https://github.com/craflin/umdoc.git";
-   	ref = "master";
-        submodules = true;
+  version = "0.3.0";
+  src = fetchFromGitHub {
+    owner = "craflin";
+    repo = "umdoc";
+    rev = "refs/tags/${version}";
+    hash = "sha256-Dvvsw52Zw4FDqzhX75ymYO1OMN9cnsKwtC7c/X4Dx4k=";
+    fetchSubmodules = true;
   };
 
   postPatch = ''
-     sed -i -e 's$include(CDeploy)$$' CMakeLists.txt
-     head -n 42 CMakeLists.txt > tmp.txt
-     mv tmp.txt CMakeLists.txt
-     export HOME=$(pwd)
-  '';
-  buildPhase =''
+    substituteInPlace CMakeLists.txt \
+     --replace-fail "include(CDeploy)" "" \
+     --replace-fail "install_deploy_export()" ""
+    head -n 42 CMakeLists.txt > tmp.txt
+    mv tmp.txt CMakeLists.txt
+    export HOME=$(pwd)
   '';
+  buildPhase = '''';
 
-  buildInputs = [ cmake texliveFull ];
+  buildInputs = [
+    cmake
+    texliveFull
+  ];
 
 }
