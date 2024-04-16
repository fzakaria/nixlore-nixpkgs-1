From: "Tomodachi94" <tomodachi94@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] c3c: migrate to finalAttrs pattern
Date: Tue, 16 Apr 2024 02:37:53 +0000
Message-ID: <304409.patch.3760be881c18@nixpkgs.nixlore.dev>
In-Reply-To: <304409@nixpkgs.nixlore.dev>
References: <304409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304409/commits/3760be881c18292c29354dcba253c0c125ff5858
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/c3c/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/compilers/c3c/default.nix b/pkgs/development/compilers/c3c/default.nix
index 440fe155b39b..2577f1321d74 100644
--- a/pkgs/development/compilers/c3c/default.nix
+++ b/pkgs/development/compilers/c3c/default.nix
@@ -10,14 +10,14 @@
 , testers
 }:
 
-llvmPackages.stdenv.mkDerivation rec {
+llvmPackages.stdenv.mkDerivation (finalAttrs: {
   pname = "c3c";
   version = "0.5.5";
 
   src = fetchFromGitHub {
     owner = "c3lang";
-    repo = pname;
-    rev = "refs/tags/${version}";
+    repo = "c3c";
+    rev = "refs/tags/${finalAttrs.version}";
     hash = "sha256-iOljE1BRVc92NJZj+nr1G6KkBTCwJEUOadXHUDNoPGk=";
   };
 
@@ -53,7 +53,7 @@ llvmPackages.stdenv.mkDerivation rec {
 
   passthru.tests = {
     version = testers.testVersion {
-      package = c3c;
+      package = finalAttrs.finalPackage;
     };
   };
 
@@ -65,4 +65,4 @@ llvmPackages.stdenv.mkDerivation rec {
     platforms = platforms.all;
     mainProgram = "c3c";
   };
-}
+})
