From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/resilio: add package option
Date: Tue, 15 Oct 2024 18:39:13 +0000
Message-ID: <348854.patch.6429b7b3228a@nixpkgs.nixlore.dev>
In-Reply-To: <348854@nixpkgs.nixlore.dev>
References: <348854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348854/commits/6429b7b3228a9e593649679cb7073e8b74f48baa
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit f0ad87bdd7adeccb8a73ebfb310d5a566ef07a8c)
---
 nixos/modules/services/networking/resilio.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/networking/resilio.nix b/nixos/modules/services/networking/resilio.nix
index 395796d39db8..9b200c38a8c2 100644
--- a/nixos/modules/services/networking/resilio.nix
+++ b/nixos/modules/services/networking/resilio.nix
@@ -5,8 +5,6 @@ with lib;
 let
   cfg = config.services.resilio;
 
-  resilioSync = pkgs.resilio-sync;
-
   sharedFoldersRecord = map (entry: {
     dir = entry.directory;
 
@@ -83,6 +81,8 @@ in
         '';
       };
 
+      package = mkPackageOption pkgs "resilio-sync" { };
+
       deviceName = mkOption {
         type = types.str;
         example = "Voltron";
@@ -285,7 +285,7 @@ in
         RuntimeDirectory = "rslsync";
         ExecStartPre = "${createConfig}/bin/create-resilio-config";
         ExecStart = ''
-          ${resilioSync}/bin/rslsync --nodaemon --config ${runConfigPath}
+          ${lib.getExe cfg.package} --nodaemon --config ${runConfigPath}
         '';
       };
     };
