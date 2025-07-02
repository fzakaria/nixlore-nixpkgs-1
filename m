From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ckdl: refactor
Date: Wed, 02 Jul 2025 17:59:44 +0000
Message-ID: <421867.patch.21aa2c5b7c9d@nixpkgs.nixlore.dev>
In-Reply-To: <421867@nixpkgs.nixlore.dev>
References: <421867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421867/commits/21aa2c5b7c9dba07a2bc0fd9018cd2d184211049
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ck/ckdl/package.nix | 50 ++++++++++++++++++--------------
 1 file changed, 28 insertions(+), 22 deletions(-)

diff --git a/pkgs/by-name/ck/ckdl/package.nix b/pkgs/by-name/ck/ckdl/package.nix
index 31645226d879..489006fd14f6 100644
--- a/pkgs/by-name/ck/ckdl/package.nix
+++ b/pkgs/by-name/ck/ckdl/package.nix
@@ -1,32 +1,39 @@
 {
-  pkgs,
   lib,
+  stdenv,
+  fetchFromGitHub,
   cmake,
   ninja,
   sphinx,
   python3Packages,
-  ...
+  ctestCheckHook,
+  enableShared ? (!stdenv.hostPlatform.isStatic),
 }:
 
-pkgs.stdenv.mkDerivation {
+stdenv.mkDerivation (finalAttrs: {
   pname = "ckdl";
   version = "1.0";
 
-  src = pkgs.fetchFromGitHub {
+  src = fetchFromGitHub {
     owner = "tjol";
     repo = "ckdl";
-    tag = "1.0";
+    tag = finalAttrs.version;
     hash = "sha256-qEfRZzoUQZ8umdWgx+N4msjPBbuwDtkN1kNDfZicRjY=";
   };
 
   outputs = [
     "bin"
     "dev"
-    "lib"
     "doc"
     "out"
   ];
 
+  postBuild = ''
+    pushd ../doc
+    make singlehtml
+    popd
+  '';
+
   nativeBuildInputs = [
     cmake
     ninja
@@ -35,32 +42,31 @@ pkgs.stdenv.mkDerivation {
   ];
 
   cmakeFlags = [
-    (lib.cmakeBool "BUILD_TESTS" true)
+    (lib.cmakeBool "BUILD_TESTS" finalAttrs.finalPackage.doCheck)
+    (lib.cmakeBool "BUILD_SHARED_LIBS" enableShared)
   ];
 
-  postPatch = ''
-    cd doc
-    make singlehtml
-    mkdir -p $doc/share/doc
-    mv _build/singlehtml $doc/share/doc/ckdl
+  nativeCheckInputs = [ ctestCheckHook ];
 
-    cd ..
-  '';
+  doCheck = true;
 
   postInstall = ''
-    mkdir -p $bin/bin
-
     # some tools that are important for debugging.
     # idk why they are not copied to bin by cmake, but I’m too tired to figure it out
-    install src/utils/ckdl-tokenize $bin/bin
-    install src/utils/ckdl-parse-events $bin/bin
-    install src/utils/ckdl-cat $bin/bin
-    touch $out
+    for exe in src/utils/ckdl-{tokenize,parse-events,cat}; do
+      ${lib.optionalString enableShared "patchelf --set-rpath $out/lib $exe"}
+      install -Dm755 $exe -t $bin/bin
+    done
+
+    mkdir -p $doc/share/doc
+    mv ../doc/_build/singlehtml $doc/share/doc/ckdl
   '';
 
   meta = {
-    description = "ckdl is a C (C11) library that implements reading and writing the KDL Document Language.";
+    description = "C (C11) library that implements reading and writing the KDL Document Language";
+    homepage = "https://ckdl.readthedocs.io";
     license = lib.licenses.mit;
     platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [ aleksana ];
   };
-}
+})
