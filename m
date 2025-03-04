From: "Jakob Klepp" <jakob.klepp@moonvision.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/nats: add option validateConfig
Date: Tue, 04 Mar 2025 17:13:09 +0000
Message-ID: <387048.patch.aea488e1d413@nixpkgs.nixlore.dev>
In-Reply-To: <387048@nixpkgs.nixlore.dev>
References: <387048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387048/commits/aea488e1d413665c6502443c3d7fb5929528e1e8
X-GitHub-Login: truh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As discussed in the comments of https://github.com/NixOS/nixpkgs/pull/322035
and in the issue https://github.com/NixOS/nixpkgs/issues/333119
config validation fails at build time when the config
references files unavailable during build time

nixos/nats: nixfmt 'nixos/modules/services/networking/nats.nix'
---
 nixos/modules/services/networking/nats.nix | 19 ++++++++++++++++---
 1 file changed, 16 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/networking/nats.nix b/nixos/modules/services/networking/nats.nix
index d6e1a326a751..b3ea8a8668d4 100644
--- a/nixos/modules/services/networking/nats.nix
+++ b/nixos/modules/services/networking/nats.nix
@@ -13,8 +13,6 @@ let
 
   format = pkgs.formats.json { };
 
-  configFile = format.generate "nats.conf" cfg.settings;
-
   validateConfig =
     file:
     pkgs.callPackage (
@@ -28,6 +26,11 @@ let
           ln -s "${configFile}" "$out"
         ''
     ) { };
+
+  unvalidatedConfigFile = format.generate "nats.conf" cfg.settings;
+
+  configFile =
+    if cfg.validateConfig then validateConfig unvalidatedConfigFile else unvalidatedConfigFile;
 in
 {
 
@@ -99,6 +102,16 @@ in
           NATS documentation](https://docs.nats.io/nats-server/configuration) for a list of options.
         '';
       };
+
+      validateConfig = mkOption {
+        type = types.bool;
+        default = true;
+        description = ''
+          If true, validate nats config at build time. When the config can't
+          be checked during build time, for example when it includes other
+          files, disable this option.
+        '';
+      };
     };
   };
 
@@ -123,7 +136,7 @@ in
         })
         {
           Type = "simple";
-          ExecStart = "${pkgs.nats-server}/bin/nats-server -c ${validateConfig configFile}";
+          ExecStart = "${pkgs.nats-server}/bin/nats-server -c ${configFile}";
           ExecReload = "${pkgs.coreutils}/bin/kill -HUP $MAINPID";
           ExecStop = "${pkgs.coreutils}/bin/kill -SIGINT $MAINPID";
           Restart = "on-failure";
