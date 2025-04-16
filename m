From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] taskflow: convert to finalAttrs pattern
Date: Wed, 16 Apr 2025 06:24:43 +0000
Message-ID: <399081.patch.9851dda36095@nixpkgs.nixlore.dev>
In-Reply-To: <399081@nixpkgs.nixlore.dev>
References: <399081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399081/commits/9851dda36095c7a9c89178125c4a9d5f825ba872
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ta/taskflow/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ta/taskflow/package.nix b/pkgs/by-name/ta/taskflow/package.nix
index ba9f64ab671b..8cc90436fbd3 100644
--- a/pkgs/by-name/ta/taskflow/package.nix
+++ b/pkgs/by-name/ta/taskflow/package.nix
@@ -7,14 +7,14 @@
   stdenv,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "taskflow";
   version = "3.9.0";
 
   src = fetchFromGitHub {
     owner = "taskflow";
     repo = "taskflow";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-omon02xgf4vV7JzpLFtHgf2MXxR6JowI+pDyAswXMUY=";
   };
 
@@ -37,7 +37,7 @@ stdenv.mkDerivation rec {
 
   cmakeFlags = [
     # building the tests implies running them in the buildPhase
-    (lib.cmakeBool "TF_BUILD_TESTS" (stdenv.buildPlatform.canExecute stdenv.hostPlatform))
+    (lib.cmakeBool "TF_BUILD_TESTS" finalAttrs.finalPackage.doCheck)
   ];
 
   doCheck = true;
@@ -47,11 +47,11 @@ stdenv.mkDerivation rec {
     homepage = "https://taskflow.github.io/";
     changelog =
       let
-        release = lib.replaceStrings [ "." ] [ "-" ] version;
+        release = lib.replaceStrings [ "." ] [ "-" ] finalAttrs.version;
       in
       "https://taskflow.github.io/taskflow/release-${release}.html";
     license = lib.licenses.mit;
     platforms = lib.platforms.unix;
     maintainers = with lib.maintainers; [ dotlambda ];
   };
-}
+})
