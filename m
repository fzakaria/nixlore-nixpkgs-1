From: "exi" <exi@wthack.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/dovecot: Do not include sieve_extensions and sieve_global_extensions if they are the default value
Date: Tue, 23 Jan 2024 06:20:06 +0000
Message-ID: <283109.patch.125869357ece@nixpkgs.nixlore.dev>
In-Reply-To: <283109@nixpkgs.nixlore.dev>
References: <283109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283109/commits/125869357ece590e35089239ea46daec30664967
X-GitHub-Login: exi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Setting them to empty string will disable the default behaviour, leading to missing extensions.
Also set the defaults to null to make them explicitly overridable with
empty lists.
---
 nixos/modules/services/mail/dovecot.nix | 29 +++++++++++++++----------
 1 file changed, 17 insertions(+), 12 deletions(-)

diff --git a/nixos/modules/services/mail/dovecot.nix b/nixos/modules/services/mail/dovecot.nix
index 8d298de6945b..0633ab26cb5d 100644
--- a/nixos/modules/services/mail/dovecot.nix
+++ b/nixos/modules/services/mail/dovecot.nix
@@ -489,17 +489,17 @@ in
       };
 
       extensions = mkOption {
-        default = [];
+        default = null;
         description = "Sieve extensions for use in user scripts";
         example = [ "notify" "imapflags" "vnd.dovecot.filter" ];
-        type = types.listOf types.str;
+        type = types.nullOr (types.listOf types.str);
       };
 
       globalExtensions = mkOption {
-        default = [];
+        default = null;
         example = [ "vnd.dovecot.environment" ];
         description = "Sieve extensions for use in global scripts";
-        type = types.listOf types.str;
+        type = types.nullOr (types.listOf types.str);
       };
 
       scripts = mkOption {
@@ -541,18 +541,23 @@ in
         perProtocol.imap.enable = [ "imap_quota" ];
       };
 
-      sieve.plugins =
-        optional (cfg.imapsieve.mailbox != []) "sieve_imapsieve"
-        ++ optional (cfg.sieve.pipeBins != []) "sieve_extprograms";
-
-      sieve.globalExtensions = optional (cfg.sieve.pipeBins != []) "vnd.dovecot.pipe";
+      sieve = {
+        plugins =
+          optional (cfg.imapsieve.mailbox != []) "sieve_imapsieve"
+          ++ optional (cfg.sieve.pipeBins != []) "sieve_extprograms";
+      } // optionalAttrs (cfg.sieve.pipeBins != []) { globalExtensions = "vnd.dovecot.pipe"; };
 
       pluginSettings = lib.mapAttrs (n: lib.mkDefault) ({
         sieve_plugins = concatStringsSep " " cfg.sieve.plugins;
-        sieve_extensions = concatStringsSep " " (map (el: "+${el}") cfg.sieve.extensions);
-        sieve_global_extensions = concatStringsSep " " (map (el: "+${el}") cfg.sieve.globalExtensions);
         sieve_pipe_bin_dir = sievePipeBinScriptDirectory;
-      } // sieveScriptSettings // imapSieveMailboxSettings);
+      } // optionalAttrs
+             (cfg.sieve.extensions != null)
+             { sieve_extensions = concatStringsSep " " (map (el: "+${el}") cfg.sieve.extensions); }
+        // optionalAttrs
+             (cfg.sieve.globalExtensions != null)
+             { sieve_global_extensions = concatStringsSep " " (map (el: "+${el}") cfg.sieve.globalExtensions); }
+        // sieveScriptSettings
+        // imapSieveMailboxSettings);
     };
 
     users.users = {
