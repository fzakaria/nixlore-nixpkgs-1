From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 033/100] vencord: use latest pnpm_10
Date: Mon, 17 Mar 2025 20:55:46 +0000
Message-ID: <390765.patch.c1bdc0ead70f@nixpkgs.nixlore.dev>
In-Reply-To: <390765@nixpkgs.nixlore.dev>
References: <390765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390765/commits/c1bdc0ead70f08fc3259fb04c81935eb9897c961
X-GitHub-Login: StoppingBuck
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 0a0418c1534434e8ac262d487ab0fad9f2df3847)
---
 pkgs/by-name/ve/vencord/package.nix | 21 ++++-----------------
 1 file changed, 4 insertions(+), 17 deletions(-)

diff --git a/pkgs/by-name/ve/vencord/package.nix b/pkgs/by-name/ve/vencord/package.nix
index 8f6b58bfbf4b..6c1dc3119ee9 100644
--- a/pkgs/by-name/ve/vencord/package.nix
+++ b/pkgs/by-name/ve/vencord/package.nix
@@ -7,25 +7,12 @@
   lib,
   nix-update,
   nodejs,
-  pnpm,
-  fetchurl,
+  pnpm_10,
   stdenv,
   writeShellScript,
   buildWebExtension ? false,
 }:
-let
-  # Credit to: @ScarsTRF (https://github.com/ScarsTRF/nixcord/blob/652dc8067b8004517ea43ebcc8d93a64f95d4327/vencord.nix#L28-L37)
-  # Due to pnpm package 10.5.2 there is a issue when building.
-  # Substituting pnpm with version 10.4.1 fixes this issue.
-  # This should be fixed in a newer version of pnpm.
-  pnpm_10-4 = pnpm.overrideAttrs (oldAttrs: {
-    version = "10.4.1";
-    src = fetchurl {
-      url = "https://registry.npmjs.org/pnpm/-/pnpm-10.4.1.tgz";
-      sha256 = "sha256-S3Aoh5hplZM9QwCDawTW0CpDvHK1Lk9+k6TKYIuVkZc=";
-    };
-  });
-in
+
 stdenv.mkDerivation (finalAttrs: {
   pname = "vencord";
   version = "1.11.6";
@@ -37,7 +24,7 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-8KAt7yFGT/DBlg2VJ7ejsOJ67Sp5cuuaKEWK3+VpL4E=";
   };
 
-  pnpmDeps = pnpm_10-4.fetchDeps {
+  pnpmDeps = pnpm_10.fetchDeps {
     inherit (finalAttrs) pname src;
     hash = "sha256-g9BSVUKpn74D9eIDj/lS1Y6w/+AnhCw++st4s4REn+A=";
   };
@@ -45,7 +32,7 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [
     git
     nodejs
-    pnpm_10-4.configHook
+    pnpm_10.configHook
   ];
 
   env = {
