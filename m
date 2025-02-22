From: "Daniel Baker" <daniel.n.baker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] vegur: use finalAttrs
Date: Sat, 22 Feb 2025 06:52:25 +0000
Message-ID: <384162.patch.65de404a3771@nixpkgs.nixlore.dev>
In-Reply-To: <384162@nixpkgs.nixlore.dev>
References: <384162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384162/commits/65de404a377102e727d3b6274814da247bb721d0
X-GitHub-Login: djacu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use `finalAttrs` with `mkDerivation` so that overriding `version`
propagates to `src.url`.
---
 pkgs/by-name/ve/vegur/package.nix | 10 ++++------
 1 file changed, 4 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ve/vegur/package.nix b/pkgs/by-name/ve/vegur/package.nix
index 16d2ce61d537..726d58fe96f9 100644
--- a/pkgs/by-name/ve/vegur/package.nix
+++ b/pkgs/by-name/ve/vegur/package.nix
@@ -4,16 +4,14 @@
   fetchzip,
 }:
 
-let
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "vegur";
+  version = "${finalAttrs.majorVersion}.${finalAttrs.minorVersion}";
   majorVersion = "0";
   minorVersion = "701";
-in
-stdenvNoCC.mkDerivation {
-  pname = "vegur";
-  version = "${majorVersion}.${minorVersion}";
 
   src = fetchzip {
-    url = "https://dotcolon.net/files/fonts/vegur_${majorVersion}${minorVersion}.zip";
+    url = "https://dotcolon.net/files/fonts/vegur_${finalAttrs.majorVersion}${finalAttrs.minorVersion}.zip";
     hash = "sha256-sGb3mEb3g15ZiVCxEfAanly8zMUopLOOjw8W4qbXLPA=";
     stripRoot = false;
   };
