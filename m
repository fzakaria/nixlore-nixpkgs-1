From: "Winston R. Milling" <Winston@Milli.ng>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] legcord: add updateScript
Date: Mon, 21 Oct 2024 01:23:42 +0000
Message-ID: <350121.patch.6ade66eec3f3@nixpkgs.nixlore.dev>
In-Reply-To: <350121@nixpkgs.nixlore.dev>
References: <350121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350121/commits/6ade66eec3f373c9c994d8e2d2454f9e13199b82
X-GitHub-Login: wrmilling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/le/legcord/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/le/legcord/package.nix b/pkgs/by-name/le/legcord/package.nix
index 2d578d085f9e..3f2bb86fd965 100644
--- a/pkgs/by-name/le/legcord/package.nix
+++ b/pkgs/by-name/le/legcord/package.nix
@@ -7,6 +7,7 @@
 , makeWrapper
 , copyDesktopItems
 , makeDesktopItem
+, nix-update-script
 }:
 stdenv.mkDerivation rec {
   pname = "legcord";
@@ -72,6 +73,8 @@ stdenv.mkDerivation rec {
     })
   ];
 
+  passthru.updateScript = nix-update-script { };
+
   meta = with lib; {
     description = "Lightweight, alternative desktop client for Discord";
     homepage = "https://legcord.app";
