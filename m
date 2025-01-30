From: "adamjhf" <git@freeth.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 031/100] tailwindcss-language-server 0.0.27 -> 0.14.1
Date: Thu, 30 Jan 2025 22:44:44 +0000
Message-ID: <378144.patch.c8794ed66299@nixpkgs.nixlore.dev>
In-Reply-To: <378144@nixpkgs.nixlore.dev>
References: <378144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378144/commits/c8794ed662997de15bcbcfb639fc95835ca443bc
X-GitHub-Login: coat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ta/tailwindcss-language-server/package.nix | 18 +++++++++++-------
 1 file changed, 11 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/ta/tailwindcss-language-server/package.nix b/pkgs/by-name/ta/tailwindcss-language-server/package.nix
index fd56c58586af..63746aa22028 100644
--- a/pkgs/by-name/ta/tailwindcss-language-server/package.nix
+++ b/pkgs/by-name/ta/tailwindcss-language-server/package.nix
@@ -2,12 +2,13 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  nodejs_22,
+  nodejs_23,
   pnpm_9,
+  cacert,
 }:
 
 let
-  version = "0.0.27";
+  version = "0.14.1";
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "tailwindcss-language-server";
@@ -16,8 +17,8 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "tailwindlabs";
     repo = "tailwindcss-intellisense";
-    rev = "@tailwindcss/language-server@v${finalAttrs.version}";
-    hash = "sha256-FphKiGMTMQj/tBmrwkPVlb+dEGjf+N4EgZtOVg7iL2M=";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-8hP61zBsNWolA60yzSBb+fPlRuHCTvRfnC1DduB4KkA=";
   };
 
   pnpmDeps = pnpm_9.fetchDeps {
@@ -28,21 +29,24 @@ stdenv.mkDerivation (finalAttrs: {
       pnpmWorkspaces
       prePnpmInstall
       ;
-    hash = "sha256-kLB84P2Zb3gXpNlXCnQFIxz8xibACB39URIhy6Na9p8=";
+    hash = "sha256-bxapagJcVPFxtKUuS4ATKr6rpAaDIFiccSANG0p3Ybc=";
   };
 
   nativeBuildInputs = [
-    nodejs_22
+    nodejs_23
     pnpm_9.configHook
   ];
 
-  buildInputs = [ nodejs_22 ];
+  buildInputs = [
+    nodejs_23
+  ];
 
   pnpmWorkspaces = [ "@tailwindcss/language-server..." ];
   prePnpmInstall = ''
     # Warning section for "pnpm@v8"
     # https://pnpm.io/cli/install#--filter-package_selector
     pnpm config set dedupe-peer-dependents false
+    export NODE_EXTRA_CA_CERTS="${cacert}/etc/ssl/certs/ca-bundle.crt"
   '';
 
   buildPhase = ''
