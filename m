From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/9] box2d: use replaceVars instead of substituteAll
Date: Tue, 01 Apr 2025 20:24:32 +0000
Message-ID: <395275.patch.3bfa33ed9958@nixpkgs.nixlore.dev>
In-Reply-To: <395275@nixpkgs.nixlore.dev>
References: <395275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395275/commits/3bfa33ed9958418600ec665825339a1f14d480af
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bo/box2d/package.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/bo/box2d/package.nix b/pkgs/by-name/bo/box2d/package.nix
index 8b29fa3afa45..27da46b1027e 100644
--- a/pkgs/by-name/bo/box2d/package.nix
+++ b/pkgs/by-name/bo/box2d/package.nix
@@ -3,7 +3,7 @@
   stdenv,
   fetchFromGitHub,
 
-  substituteAll,
+  replaceVars,
 
   # nativeBuildInputs
   cmake,
@@ -41,8 +41,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   patches = [
     # prevent CMake from trying to download some libraries from the internet
-    (substituteAll {
-      src = ./cmake_dont_fetch_enkits.patch;
+    (replaceVars ./cmake_dont_fetch_enkits.patch {
       enkits_src = fetchFromGitHub {
         owner = "dougbinks";
         repo = "enkiTS";
