From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pythonDocs: update generate.sh
Date: Thu, 05 Sep 2024 20:38:43 +0000
Message-ID: <339906.patch.787c330b1cf1@nixpkgs.nixlore.dev>
In-Reply-To: <339906@nixpkgs.nixlore.dev>
References: <339906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339906/commits/787c330b1cf162efa1ef4df22a7c3102edd1710f
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../interpreters/python/cpython/docs/generate.sh            | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/interpreters/python/cpython/docs/generate.sh b/pkgs/development/interpreters/python/cpython/docs/generate.sh
index 46db4d87d7f6..b4eb74dad6d7 100755
--- a/pkgs/development/interpreters/python/cpython/docs/generate.sh
+++ b/pkgs/development/interpreters/python/cpython/docs/generate.sh
@@ -11,7 +11,7 @@ ${VERSIONS}
 
 
 cat >default.nix <<EOF
-{ stdenv, fetchurl, lib }:
+{ callPackage }:
 
 let
 pythonDocs = {
@@ -57,9 +57,7 @@ EOF
 
         attrname=python${major}${minor}
         cat >>default.nix <<EOF
-    ${attrname} = import ./${major}.${minor}-${type}.nix {
-      inherit stdenv fetchurl lib;
-    };
+    ${attrname} = callPackage ./${major}.${minor}-${type}.nix { };
 EOF
 
         echo "done."
