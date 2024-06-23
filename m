From: "euxane" <euxane.trangirard@pacien.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/stalwart-mail: add module-local stateVersion option
Date: Sun, 23 Jun 2024 01:20:50 +0000
Message-ID: <321873.patch.3543443f013e@nixpkgs.nixlore.dev>
In-Reply-To: <321873@nixpkgs.nixlore.dev>
References: <321873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321873/commits/3543443f013eef8257bfc58e1e01bdf9443d13dd
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This adds a `services.stalwart-mail.stateVersion` option allowing the
consumer to choose which defaults to use for this module. This is
desirable for those wishing to use the new defaults before the next
release, and eases state migration for just this module.

This follows the discussion at
https://github.com/NixOS/nixpkgs/pull/315908#issuecomment-2158419391
---
 nixos/modules/services/mail/stalwart-mail.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/mail/stalwart-mail.nix b/nixos/modules/services/mail/stalwart-mail.nix
index ed3c5389354c..b609c83c10e3 100644
--- a/nixos/modules/services/mail/stalwart-mail.nix
+++ b/nixos/modules/services/mail/stalwart-mail.nix
@@ -7,7 +7,7 @@ let
   configFormat = pkgs.formats.toml { };
   configFile = configFormat.generate "stalwart-mail.toml" cfg.settings;
   dataDir = "/var/lib/stalwart-mail";
-  useLegacyStorage = versionOlder config.system.stateVersion "24.11";
+  useLegacyStorage = versionOlder cfg.stateVersion "24.11";
 
 in {
   options.services.stalwart-mail = {
@@ -15,6 +15,14 @@ in {
 
     package = mkPackageOption pkgs "stalwart-mail" { };
 
+    stateVersion = mkOption {
+      type = types.str;
+      default = config.system.stateVersion;
+      description = ''
+        State version determining the defaults for this module.
+      '';
+    };
+
     settings = mkOption {
       inherit (configFormat) type;
       default = { };
