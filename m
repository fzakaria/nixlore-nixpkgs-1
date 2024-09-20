From: "Aidan Gauland" <aidalgol@fastmail.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] heroic: Set updateScript
Date: Fri, 20 Sep 2024 21:51:22 +0000
Message-ID: <343364.patch.f9f65a7b294b@nixpkgs.nixlore.dev>
In-Reply-To: <343364@nixpkgs.nixlore.dev>
References: <343364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343364/commits/f9f65a7b294be3398341e850f081de981a948ba2
X-GitHub-Login: aidalgol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is easy now with pnpm.
---
 pkgs/games/heroic/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/games/heroic/default.nix b/pkgs/games/heroic/default.nix
index 4a4e2abd66d1..c31759574fb8 100644
--- a/pkgs/games/heroic/default.nix
+++ b/pkgs/games/heroic/default.nix
@@ -1,6 +1,7 @@
 { lib
 , stdenv
 , fetchFromGitHub
+, nix-update-script
 , pnpm
 , nodejs
 , makeWrapper
@@ -93,6 +94,11 @@ stdenv.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
+  passthru = {
+    inherit (finalAttrs) pnpmDeps;
+    updateScript = nix-update-script { };
+  };
+
   meta = with lib; {
     description = "Native GOG, Epic, and Amazon Games Launcher for Linux, Windows and Mac";
     homepage = "https://github.com/Heroic-Games-Launcher/HeroicGamesLauncher";
