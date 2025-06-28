From: =?utf-8?q?Dyego_Aur=C3=A9lio?= <dyegoaurelio@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] forge-mtg: add updateScript
Date: Sat, 28 Jun 2025 00:26:40 +0000
Message-ID: <420657.patch.b7609ba68d22@nixpkgs.nixlore.dev>
In-Reply-To: <420657@nixpkgs.nixlore.dev>
References: <420657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420657/commits/b7609ba68d220133f8918a1989aa6eff59aeae48
X-GitHub-Login: dyegoaurelio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Christopher Fredén <me@icetan.org>
---
 pkgs/by-name/fo/forge-mtg/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/fo/forge-mtg/package.nix b/pkgs/by-name/fo/forge-mtg/package.nix
index 683fe9a51f31..ef078bbe0298 100644
--- a/pkgs/by-name/fo/forge-mtg/package.nix
+++ b/pkgs/by-name/fo/forge-mtg/package.nix
@@ -10,6 +10,7 @@
   makeDesktopItem,
   copyDesktopItems,
   imagemagick,
+  nix-update-script,
 }:
 
 let
@@ -122,6 +123,10 @@ maven.buildMavenPackage {
     done
   '';
 
+  passthru.updateScript = nix-update-script {
+    extraArgs = [ "--version-regex=forge-(.*)" ];
+  };
+
   meta = with lib; {
     description = "Magic: the Gathering card game with rules enforcement";
     homepage = "https://card-forge.github.io/forge";
