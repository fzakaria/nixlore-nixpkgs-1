From: "Tobias Mayer" <tobim@fastmail.fm>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] rapidjson: remove questionable options
Date: Wed, 31 Jul 2024 10:19:53 +0000
Message-ID: <331251.patch.4431ea6e0fde@nixpkgs.nixlore.dev>
In-Reply-To: <331251@nixpkgs.nixlore.dev>
References: <331251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331251/commits/4431ea6e0fde896555dcbc1ff3a1e4b80a517eba
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 17bedbfc7cedde9df2db9fec1782f25b7d0fba9c)
---
 .../libraries/rapidjson/default.nix           | 19 ++-----------------
 1 file changed, 2 insertions(+), 17 deletions(-)

diff --git a/pkgs/development/libraries/rapidjson/default.nix b/pkgs/development/libraries/rapidjson/default.nix
index dcec1e25f700..97c76cf9e530 100644
--- a/pkgs/development/libraries/rapidjson/default.nix
+++ b/pkgs/development/libraries/rapidjson/default.nix
@@ -6,9 +6,7 @@
 , graphviz
 , gtest
 , valgrind
-, buildDocs ? true
 , buildTests ? !stdenv.hostPlatform.isStatic && !stdenv.isDarwin
-, buildExamples ? true
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -17,10 +15,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   outputs = [
     "out"
-  ] ++ lib.optionals buildDocs [
     "doc"
-  ] ++ lib.optionals buildExamples [
-    "example"
   ];
 
   src = fetchFromGitHub {
@@ -38,15 +33,14 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [
     cmake
-  ] ++ lib.optionals buildDocs [
     doxygen
     graphviz
   ];
 
   cmakeFlags = [
-    (lib.cmakeBool "RAPIDJSON_BUILD_DOC" buildDocs)
+    (lib.cmakeBool "RAPIDJSON_BUILD_DOC" true)
     (lib.cmakeBool "RAPIDJSON_BUILD_TESTS" buildTests)
-    (lib.cmakeBool "RAPIDJSON_BUILD_EXAMPLES" buildExamples)
+    (lib.cmakeBool "RAPIDJSON_BUILD_EXAMPLES" true)
     # gtest 1.13+ requires C++14 or later.
     (lib.cmakeBool "RAPIDJSON_BUILD_CXX11" false)
     (lib.cmakeBool "RAPIDJSON_BUILD_CXX17" true)
@@ -61,15 +55,6 @@ stdenv.mkDerivation (finalAttrs: {
     valgrind
   ];
 
-  postInstall = lib.optionalString buildExamples ''
-    mkdir -p $example/bin
-
-    find bin -type f -executable \
-      -not -name "perftest" \
-      -not -name "unittest" \
-      -exec cp -a {} $example/bin \;
-  '';
-
   meta = with lib; {
     description = "Fast JSON parser/generator for C++ with both SAX/DOM style API";
     homepage = "http://rapidjson.org/";
