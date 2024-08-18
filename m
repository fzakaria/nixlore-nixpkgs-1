From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 041/100] nixos/services.rss2email: remove `with lib;`
Date: Sun, 18 Aug 2024 15:34:53 +0000
Message-ID: <335631.patch.a19107dd8a14@nixpkgs.nixlore.dev>
In-Reply-To: <335631@nixpkgs.nixlore.dev>
References: <335631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335631/commits/a19107dd8a14bc20a905329c2eaf3c7f6f5d3505
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/mail/rss2email.nix | 35 +++++++++++------------
 1 file changed, 16 insertions(+), 19 deletions(-)

diff --git a/nixos/modules/services/mail/rss2email.nix b/nixos/modules/services/mail/rss2email.nix
index c3327f7b436c..12553b9d8919 100644
--- a/nixos/modules/services/mail/rss2email.nix
+++ b/nixos/modules/services/mail/rss2email.nix
@@ -1,7 +1,4 @@
 { config, lib, pkgs, ... }:
-
-with lib;
-
 let
   cfg = config.services.rss2email;
 in {
@@ -12,25 +9,25 @@ in {
 
     services.rss2email = {
 
-      enable = mkOption {
-        type = types.bool;
+      enable = lib.mkOption {
+        type = lib.types.bool;
         default = false;
         description = "Whether to enable rss2email.";
       };
 
-      to = mkOption {
-        type = types.str;
+      to = lib.mkOption {
+        type = lib.types.str;
         description = "Mail address to which to send emails";
       };
 
-      interval = mkOption {
-        type = types.str;
+      interval = lib.mkOption {
+        type = lib.types.str;
         default = "12h";
         description = "How often to check the feeds, in systemd interval format";
       };
 
-      config = mkOption {
-        type = with types; attrsOf (oneOf [ str int bool ]);
+      config = lib.mkOption {
+        type = with lib.types; attrsOf (oneOf [ str int bool ]);
         default = {};
         description = ''
           The configuration to give rss2email.
@@ -48,17 +45,17 @@ in {
         '';
       };
 
-      feeds = mkOption {
+      feeds = lib.mkOption {
         description = "The feeds to watch.";
-        type = types.attrsOf (types.submodule {
+        type = lib.types.attrsOf (lib.types.submodule {
           options = {
-            url = mkOption {
-              type = types.str;
+            url = lib.mkOption {
+              type = lib.types.str;
               description = "The URL at which to fetch the feed.";
             };
 
-            to = mkOption {
-              type = with types; nullOr str;
+            to = lib.mkOption {
+              type = with lib.types; nullOr str;
               default = null;
               description = ''
                 Email address to which to send feed items.
@@ -78,7 +75,7 @@ in {
 
   ###### implementation
 
-  config = mkIf cfg.enable {
+  config = lib.mkIf cfg.enable {
     users.groups = {
       rss2email.gid = config.ids.gids.rss2email;
     };
@@ -104,7 +101,7 @@ in {
     systemd.services.rss2email = let
       conf = pkgs.writeText "rss2email.cfg" (lib.generators.toINI {} ({
           DEFAULT = cfg.config;
-        } // lib.mapAttrs' (name: feed: nameValuePair "feed.${name}" (
+        } // lib.mapAttrs' (name: feed: lib.nameValuePair "feed.${name}" (
           { inherit (feed) url; } //
           lib.optionalAttrs (feed.to != null) { inherit (feed) to; }
         )) cfg.feeds
