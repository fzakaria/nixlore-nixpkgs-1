From: "delliottxyz" <150736012+delliottxyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "ddns-updater: disable updates"
Date: Fri, 10 Jan 2025 13:28:39 +0000
Message-ID: <372648.patch.130c218c6172@nixpkgs.nixlore.dev>
In-Reply-To: <372648@nixpkgs.nixlore.dev>
References: <372648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372648/commits/130c218c61720fbc3f7aa26f0cf2d64933a89fba
X-GitHub-Login: delliottxyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dd/ddns-updater/package.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/by-name/dd/ddns-updater/package.nix b/pkgs/by-name/dd/ddns-updater/package.nix
index 453b18d4d939..8ceaeecd14de 100644
--- a/pkgs/by-name/dd/ddns-updater/package.nix
+++ b/pkgs/by-name/dd/ddns-updater/package.nix
@@ -29,9 +29,6 @@ buildGoModule rec {
     tests = {
       inherit (nixosTests) ddns-updater;
     };
-    # nixpkgs-update: no auto update
-    # Necessary only as rryantm keeps getting confused and thinks 2.6.1 is newer than 2.7.0
-    # TODO remove once version newer than 2.7.0 is released
     updateScript = nix-update-script { };
   };
 
