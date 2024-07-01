From: "Steve Chavez" <stevechavezast@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Apply suggestions from code review
Date: Mon, 01 Jul 2024 00:55:41 +0000
Message-ID: <323686.patch.b741cbd05bb9@nixpkgs.nixlore.dev>
In-Reply-To: <323686@nixpkgs.nixlore.dev>
References: <323686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323686/commits/b741cbd05bb97119a6e563649541cf70fef72dc6
X-GitHub-Login: steve-chavez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Wolfgang Walther <walther@technowledgy.de>
Co-authored-by: Anderson Torres <torres.anderson.85@protonmail.com>
---
 pkgs/by-name/st/STC/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/st/STC/package.nix b/pkgs/by-name/st/STC/package.nix
index 75947ff07d36..80cc12002390 100644
--- a/pkgs/by-name/st/STC/package.nix
+++ b/pkgs/by-name/st/STC/package.nix
@@ -12,7 +12,7 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "stclib";
     repo = "STC";
-    rev = "refs/tags/v${finalAttrs.version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-vbFv1jPVeMQC58fVjoNlbB5w3EM/v4NGKqx0XvaJuns=";
   };
 
@@ -27,12 +27,12 @@ stdenv.mkDerivation (finalAttrs: {
 
   installPhase =
     let
-      pc = rec {
-        name = "${finalAttrs.pname}.pc";
+      pc = {
+        name = "stc.pc";
         file = writeText name ''
           includedir=@PREFIX@/include
 
-          Name: ${finalAttrs.pname}
+          Name: stc
           Description: Smart Template Containers
           URL: https://github.com/stclib/STC
           Version: ${finalAttrs.version}
