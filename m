From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] freeplane: use `makeBinaryWrapper`
Date: Sun, 19 May 2024 17:15:28 +0000
Message-ID: <312940.patch.c94251cd8feb@nixpkgs.nixlore.dev>
In-Reply-To: <312940@nixpkgs.nixlore.dev>
References: <312940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312940/commits/c94251cd8feb57a30896a613d72fc383969bfeb0
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fr/freeplane/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fr/freeplane/package.nix b/pkgs/by-name/fr/freeplane/package.nix
index e44520ca043a..2346b51ceae5 100644
--- a/pkgs/by-name/fr/freeplane/package.nix
+++ b/pkgs/by-name/fr/freeplane/package.nix
@@ -2,7 +2,7 @@
   stdenvNoCC,
   lib,
   fetchFromGitHub,
-  makeWrapper,
+  makeBinaryWrapper,
   makeDesktopItem,
   writeText,
   jdk17,
@@ -88,7 +88,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   inherit pname version src;
 
   nativeBuildInputs = [
-    makeWrapper
+    makeBinaryWrapper
     jdk
     gradle
   ];
