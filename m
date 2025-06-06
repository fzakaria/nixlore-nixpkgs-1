From: "Andrew Benbow" <andrew.benbow@posteo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/drupal: bugfix postsInstall hook and options
Date: Fri, 06 Jun 2025 21:42:37 +0000
Message-ID: <414592.patch.51e0229d2dda@nixpkgs.nixlore.dev>
In-Reply-To: <414592@nixpkgs.nixlore.dev>
References: <414592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414592/commits/51e0229d2ddafb59792ef3c4f92be129ba6c1980
X-GitHub-Login: OulipianSummer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/drupal.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/services/web-apps/drupal.nix b/nixos/modules/services/web-apps/drupal.nix
index 3d6726c7393b..8e4b1bf1dc0d 100644
--- a/nixos/modules/services/web-apps/drupal.nix
+++ b/nixos/modules/services/web-apps/drupal.nix
@@ -50,7 +50,7 @@ let
         runHook postInstall
       '';
 
-      postInstallPhase = ''
+      postInstall = ''
         ln -s ${cfg.filesDir} $out/share/php/drupal/sites/default/files
         ln -s ${cfg.stateDir}/sites/default/settings.php $out/share/php/drupal/sites/default/settings.php
         ln -s ${cfg.modulesDir} $out/share/php/drupal/modules
@@ -91,14 +91,14 @@ let
           type = types.path;
           default = "/var/lib/drupal/${name}/modules";
           defaultText = "/var/lib/drupal/<name>/modules";
-          description = "The location of Drupal modules.";
+          description = "The location for users to install Drupal modules.";
         };
 
         themesDir = mkOption {
           type = types.path;
           default = "/var/lib/drupal/${name}/themes";
-          defaultText = "/varlib/drupal/<name>/themes";
-          description = "The location of Drupal themes.";
+          defaultText = "/var/lib/drupal/<name>/themes";
+          description = "The location for users to install Drupal themes.";
         };
 
         phpOptions = mkOption {
