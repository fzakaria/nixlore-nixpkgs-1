From: "DontEatOreo" <57304299+DontEatOreo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] vencord: 1.11.5 -> 1.11.6
Date: Fri, 07 Mar 2025 09:20:47 +0000
Message-ID: <387833.patch.97adc67cd7f3@nixpkgs.nixlore.dev>
In-Reply-To: <387833@nixpkgs.nixlore.dev>
References: <387833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387833/commits/97adc67cd7f3a9aaecd3fd279531270c082ce9d2
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Vendicated/Vencord/compare/v1.11.5...v1.11.6

Temporarily add `pnpm_10-4` to fix deps issue until a newer `pnpm` comes
out

Co-authored-by: Scar Vorrix <scarlemmhd@gmail.com>
(cherry picked from commit 2bf303a70a9ce39d2ae1e4addac6a4c7176c71f8)
---
 pkgs/by-name/ve/vencord/package.nix | 27 ++++++++++++++++++++-------
 1 file changed, 20 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/ve/vencord/package.nix b/pkgs/by-name/ve/vencord/package.nix
index 628247ff043b..0bfc62b61a4b 100644
--- a/pkgs/by-name/ve/vencord/package.nix
+++ b/pkgs/by-name/ve/vencord/package.nix
@@ -7,32 +7,45 @@
   lib,
   nix-update,
   nodejs,
-  pnpm_9,
+  pnpm,
+  fetchurl,
   stdenv,
   writeShellScript,
   buildWebExtension ? false,
 }:
+let
+  # Credit to: @ScarsTRF (https://github.com/ScarsTRF/nixcord/blob/652dc8067b8004517ea43ebcc8d93a64f95d4327/vencord.nix#L28-L37)
+  # Due to pnpm package 10.5.2 there is a issue when building.
+  # Substituting pnpm with version 10.4.1 fixes this issue.
+  # This should be fixed in a newer version of pnpm.
+  pnpm_10-4 = pnpm.overrideAttrs (oldAttrs: {
+    version = "10.4.1";
+    src = fetchurl {
+      url = "https://registry.npmjs.org/pnpm/-/pnpm-10.4.1.tgz";
+      sha256 = "sha256-S3Aoh5hplZM9QwCDawTW0CpDvHK1Lk9+k6TKYIuVkZc=";
+    };
+  });
+in
 stdenv.mkDerivation (finalAttrs: {
   pname = "vencord";
-  version = "1.11.5";
+  version = "1.11.6";
 
   src = fetchFromGitHub {
     owner = "Vendicated";
     repo = "Vencord";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-hdlFL95DFVeUs08/wg6EA5CfV6KeUGaS9kcLGRMyNgY=";
+    hash = "sha256-8KAt7yFGT/DBlg2VJ7ejsOJ67Sp5cuuaKEWK3+VpL4E=";
   };
 
-  pnpmDeps = pnpm_9.fetchDeps {
+  pnpmDeps = pnpm_10-4.fetchDeps {
     inherit (finalAttrs) pname src;
-
-    hash = "sha256-0afgeJkK0OQWoqF0b8pHPMsiTKox84YmwBhtNWGyVAg=";
+    hash = "sha256-g9BSVUKpn74D9eIDj/lS1Y6w/+AnhCw++st4s4REn+A=";
   };
 
   nativeBuildInputs = [
     git
     nodejs
-    pnpm_9.configHook
+    pnpm_10-4.configHook
   ];
 
   env = {
