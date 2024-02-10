From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] lightning: refactor
Date: Sat, 10 Feb 2024 13:13:07 +0000
Message-ID: <287768.patch.be1826567111@nixpkgs.nixlore.dev>
In-Reply-To: <287768@nixpkgs.nixlore.dev>
References: <287768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287768/commits/be18265671110919a8155fa58b46b862c04b7c7a
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- get rid of pname parameterization
- split outputs
- strictDeps
- get rid of nested with
---
 pkgs/by-name/li/lightning/package.nix | 16 ++++++++++------
 1 file changed, 10 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/li/lightning/package.nix b/pkgs/by-name/li/lightning/package.nix
index c7a3b31a9032..bd837166fd89 100644
--- a/pkgs/by-name/li/lightning/package.nix
+++ b/pkgs/by-name/li/lightning/package.nix
@@ -1,7 +1,7 @@
 { lib
-, stdenv
 , fetchurl
 , libopcodes
+, stdenv
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -9,15 +9,19 @@ stdenv.mkDerivation (finalAttrs: {
   version = "2.2.2";
 
   src = fetchurl {
-    url = "mirror://gnu/lightning/${finalAttrs.pname}-${finalAttrs.version}.tar.gz";
+    url = "mirror://gnu/lightning/lightning-${finalAttrs.version}.tar.gz";
     hash = "sha256-CsqCQt6tF9YhF7z8sHjmqeqFbMgXQoE8noOUvM5zs+I=";
   };
 
+  outputs = [ "out" "dev" "info" ];
+
   nativeCheckInputs = [ libopcodes ];
 
+  strictDeps = true;
+
   doCheck = true;
 
-  meta = with lib; {
+  meta = {
     homepage = "https://www.gnu.org/software/lightning/";
     description = "Run-time code generation library";
     longDescription = ''
@@ -26,9 +30,9 @@ stdenv.mkDerivation (finalAttrs: {
       it abstracts over the target CPU, as it exposes to the clients a
       standardized RISC instruction set inspired by the MIPS and SPARC chips.
     '';
-    maintainers = with maintainers; [ AndersonTorres ];
-    license = licenses.lgpl3Plus;
-    platforms = platforms.unix;
+    maintainers = with lib.maintainers; [ AndersonTorres ];
+    license = with lib.licenses; [ lgpl3Plus ];
+    platforms = lib.platforms.unix;
     broken = stdenv.isDarwin; # failing tests
   };
 })
