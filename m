From: "fred21O4" <67189813+fred21O4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Allow r2modman to handle ror2mm://
Date: Sun, 25 May 2025 02:29:34 +0000
Message-ID: <410692.patch.12f8e1db094b@nixpkgs.nixlore.dev>
In-Reply-To: <410692@nixpkgs.nixlore.dev>
References: <410692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410692/commits/12f8e1db094bccb758b93fedae18ae93bc476638
X-GitHub-Login: fred21O4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This change allows users to install mods using the "Install with Mod Manager" button on Thunderstore
---
 pkgs/by-name/r2/r2modman/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/r2/r2modman/package.nix b/pkgs/by-name/r2/r2modman/package.nix
index 8ff252ef6fdf..b0eecbe5bbf7 100644
--- a/pkgs/by-name/r2/r2modman/package.nix
+++ b/pkgs/by-name/r2/r2modman/package.nix
@@ -95,11 +95,12 @@ stdenv.mkDerivation (finalAttrs: {
   desktopItems = [
     (makeDesktopItem {
       name = "r2modman";
-      exec = "r2modman";
+      exec = "r2modman %U";
       icon = "r2modman";
       desktopName = "r2modman";
       comment = finalAttrs.meta.description;
       categories = [ "Game" ];
+      mimeTypes = [ "x-scheme-handler/ror2mm" ];
       keywords = [
         "launcher"
         "mod manager"
