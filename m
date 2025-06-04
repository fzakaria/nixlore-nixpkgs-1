From: "merrkry" <merrkry@tsubasa.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] memogram: 0.2.4 -> 0.2.5
Date: Wed, 04 Jun 2025 18:25:12 +0000
Message-ID: <414005.patch.b2b30651aa99@nixpkgs.nixlore.dev>
In-Reply-To: <414005@nixpkgs.nixlore.dev>
References: <414005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414005/commits/b2b30651aa999c821fdc13766a35b320d1196516
X-GitHub-Login: merrkry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/memogram/package.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/me/memogram/package.nix b/pkgs/by-name/me/memogram/package.nix
index 9205ea5d3f5b..ebe7c03b0196 100644
--- a/pkgs/by-name/me/memogram/package.nix
+++ b/pkgs/by-name/me/memogram/package.nix
@@ -4,18 +4,18 @@
   fetchFromGitHub,
   nix-update-script,
 }:
-buildGoModule rec {
+buildGoModule (finalAttrs: {
   pname = "memogram";
-  version = "0.2.4";
+  version = "0.2.5";
 
   src = fetchFromGitHub {
     owner = "usememos";
     repo = "telegram-integration";
-    tag = "v${version}";
-    hash = "sha256-nhNVo8Bp/g/IWyj548BQlyxPy1t3DDCyLmInDwQCH4c=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-Q3C1Ehs2TMeKsnjcNiL4HK08sCeWXjqVHiE55iHs0g8=";
   };
 
-  vendorHash = "sha256-g8mAG5l2juOVaem2xk+pPVzKYNJHbWbkS/D0LwF+XdM=";
+  vendorHash = "sha256-3NdWhckcXUEeKLz2G7xsHlbIBViyvFDCQzNVvaDi48U=";
 
   subPackages = [ "bin/memogram" ];
 
@@ -24,10 +24,10 @@ buildGoModule rec {
   meta = {
     description = "Easy to use integration service for syncing messages and images from a Telegram bot into your Memos";
     homepage = "https://github.com/usememos/telegram-integration";
-    changelog = "https://github.com/usememos/telegram-integration/releases/v${version}";
+    changelog = "https://github.com/usememos/telegram-integration/releases/v${finalAttrs.version}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ merrkry ];
     mainProgram = "memogram";
     platforms = lib.platforms.linux;
   };
-}
+})
