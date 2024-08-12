From: "Darragh Elliott" <me@delliott.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ddns-updater: disable updates By disabling updates r-ryantm will stop trying to update it. This can be reverted once a newer version of ddns-updater is released
Date: Mon, 12 Aug 2024 19:45:37 +0000
Message-ID: <334215.patch.4935c3810272@nixpkgs.nixlore.dev>
In-Reply-To: <334215@nixpkgs.nixlore.dev>
References: <334215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334215/commits/4935c381027272a7b1bf0c5eea672d4526245b3c
X-GitHub-Login: delliottxyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dd/ddns-updater/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/dd/ddns-updater/package.nix b/pkgs/by-name/dd/ddns-updater/package.nix
index 8ceaeecd14de..453b18d4d939 100644
--- a/pkgs/by-name/dd/ddns-updater/package.nix
+++ b/pkgs/by-name/dd/ddns-updater/package.nix
@@ -29,6 +29,9 @@ buildGoModule rec {
     tests = {
       inherit (nixosTests) ddns-updater;
     };
+    # nixpkgs-update: no auto update
+    # Necessary only as rryantm keeps getting confused and thinks 2.6.1 is newer than 2.7.0
+    # TODO remove once version newer than 2.7.0 is released
     updateScript = nix-update-script { };
   };
 
