From: "Erin of Yukis" <erin-dev@ninetailed.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] Format using `nixfmt`
Date: Sun, 04 Feb 2024 00:13:51 +0000
Message-ID: <286184.patch.18703407f206@nixpkgs.nixlore.dev>
In-Reply-To: <286184@nixpkgs.nixlore.dev>
References: <286184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286184/commits/18703407f206b9adcaab893c55257397d1c23ca0
X-GitHub-Login: ntninja
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/mail/dovecot.nix | 151 ++++++++++++------------
 1 file changed, 74 insertions(+), 77 deletions(-)

diff --git a/nixos/modules/services/mail/dovecot.nix b/nixos/modules/services/mail/dovecot.nix
index 6766cb32113b..68ac9284a49c 100644
--- a/nixos/modules/services/mail/dovecot.nix
+++ b/nixos/modules/services/mail/dovecot.nix
@@ -174,15 +174,14 @@ let
 
   # Those settings are automatically set based on other parts
   # of this module.
-  automaticallySetPluginSettings =
-    [
-      "sieve_plugins"
-      "sieve_extensions"
-      "sieve_global_extensions"
-      "sieve_pipe_bin_dir"
-    ]
-    ++ (builtins.attrNames sieveScriptSettings)
-    ++ (builtins.attrNames imapSieveMailboxSettings);
+  automaticallySetPluginSettings = [
+    "sieve_plugins"
+    "sieve_extensions"
+    "sieve_global_extensions"
+    "sieve_pipe_bin_dir"
+  ]
+  ++ (builtins.attrNames sieveScriptSettings)
+  ++ (builtins.attrNames imapSieveMailboxSettings);
 
   # The idea is to match everything that looks like `$term =`
   # but not `# $term something something`
@@ -806,38 +805,37 @@ in
       ];
     };
 
-    users.users =
-      {
-        dovenull = {
-          uid = config.ids.uids.dovenull2;
-          description = "Dovecot user for untrusted logins";
-          group = "dovenull";
-        };
-      }
-      // optionalAttrs (cfg.user == "dovecot2") {
-        dovecot2 = {
-          uid = config.ids.uids.dovecot2;
-          description = "Dovecot user";
-          group = cfg.group;
-        };
-      }
-      // optionalAttrs (cfg.createMailUser && cfg.mailUser != null) {
-        ${cfg.mailUser} = {
-          description = "Virtual Mail User";
-          isSystemUser = true;
-        } // optionalAttrs (cfg.mailGroup != null) { group = cfg.mailGroup; };
+    users.users = {
+      dovenull = {
+        uid = config.ids.uids.dovenull2;
+        description = "Dovecot user for untrusted logins";
+        group = "dovenull";
       };
-
-    users.groups =
-      {
-        dovenull.gid = config.ids.gids.dovenull2;
-      }
-      // optionalAttrs (cfg.group == "dovecot2") {
-        dovecot2.gid = config.ids.gids.dovecot2;
-      }
-      // optionalAttrs (cfg.createMailUser && cfg.mailGroup != null) {
-        ${cfg.mailGroup} = { };
+    }
+    // optionalAttrs (cfg.user == "dovecot2") {
+      dovecot2 = {
+        uid = config.ids.uids.dovecot2;
+        description = "Dovecot user";
+        group = cfg.group;
       };
+    }
+    // optionalAttrs (cfg.createMailUser && cfg.mailUser != null) {
+      ${cfg.mailUser} = {
+        description = "Virtual Mail User";
+        isSystemUser = true;
+      }
+      // optionalAttrs (cfg.mailGroup != null) { group = cfg.mailGroup; };
+    };
+
+    users.groups = {
+      dovenull.gid = config.ids.gids.dovenull2;
+    }
+    // optionalAttrs (cfg.group == "dovecot2") {
+      dovecot2.gid = config.ids.gids.dovecot2;
+    }
+    // optionalAttrs (cfg.createMailUser && cfg.mailGroup != null) {
+      ${cfg.mailGroup} = { };
+    };
 
     environment.etc."dovecot/modules".source = modulesDir;
     environment.etc."dovecot/dovecot.conf".source = cfg.configFile;
@@ -865,44 +863,43 @@ in
       # When copying sieve scripts preserve the original time stamp
       # (should be 0) so that the compiled sieve script is newer than
       # the source file and Dovecot won't try to compile it.
-      preStart =
-        ''
-          rm -rf ${stateDir}/sieve ${stateDir}/imapsieve
-        ''
-        + optionalString (cfg.sieve.scripts != { }) ''
-          mkdir -p ${stateDir}/sieve
-          ${concatStringsSep "\n" (
-            mapAttrsToList (to: from: ''
-              if [ -d '${from}' ]; then
-                mkdir '${stateDir}/sieve/${to}'
-                cp -p "${from}/"*.sieve '${stateDir}/sieve/${to}'
-              else
-                cp -p '${from}' '${stateDir}/sieve/${to}'
-              fi
-              ${pkgs.dovecot_pigeonhole}/bin/sievec '${stateDir}/sieve/${to}'
-            '') cfg.sieve.scripts
-          )}
-          chown -R '${cfg.mailUser}:${cfg.mailGroup}' '${stateDir}/sieve'
-        ''
-        + optionalString (cfg.imapsieve.mailbox != [ ]) ''
-          mkdir -p ${stateDir}/imapsieve/{before,after}
-
-          ${concatMapStringsSep "\n" (
-            el:
-            optionalString (el.before != null) ''
-              cp -p ${el.before} ${stateDir}/imapsieve/before/${baseNameOf el.before}
-              ${pkgs.dovecot_pigeonhole}/bin/sievec '${stateDir}/imapsieve/before/${baseNameOf el.before}'
-            ''
-            + optionalString (el.after != null) ''
-              cp -p ${el.after} ${stateDir}/imapsieve/after/${baseNameOf el.after}
-              ${pkgs.dovecot_pigeonhole}/bin/sievec '${stateDir}/imapsieve/after/${baseNameOf el.after}'
-            ''
-          ) cfg.imapsieve.mailbox}
-
-          ${optionalString (
-            cfg.mailUser != null && cfg.mailGroup != null
-          ) "chown -R '${cfg.mailUser}:${cfg.mailGroup}' '${stateDir}/imapsieve'"}
-        '';
+      preStart = ''
+        rm -rf ${stateDir}/sieve ${stateDir}/imapsieve
+      ''
+      + optionalString (cfg.sieve.scripts != { }) ''
+        mkdir -p ${stateDir}/sieve
+        ${concatStringsSep "\n" (
+          mapAttrsToList (to: from: ''
+            if [ -d '${from}' ]; then
+              mkdir '${stateDir}/sieve/${to}'
+              cp -p "${from}/"*.sieve '${stateDir}/sieve/${to}'
+            else
+              cp -p '${from}' '${stateDir}/sieve/${to}'
+            fi
+            ${pkgs.dovecot_pigeonhole}/bin/sievec '${stateDir}/sieve/${to}'
+          '') cfg.sieve.scripts
+        )}
+        chown -R '${cfg.mailUser}:${cfg.mailGroup}' '${stateDir}/sieve'
+      ''
+      + optionalString (cfg.imapsieve.mailbox != [ ]) ''
+        mkdir -p ${stateDir}/imapsieve/{before,after}
+
+        ${concatMapStringsSep "\n" (
+          el:
+          optionalString (el.before != null) ''
+            cp -p ${el.before} ${stateDir}/imapsieve/before/${baseNameOf el.before}
+            ${pkgs.dovecot_pigeonhole}/bin/sievec '${stateDir}/imapsieve/before/${baseNameOf el.before}'
+          ''
+          + optionalString (el.after != null) ''
+            cp -p ${el.after} ${stateDir}/imapsieve/after/${baseNameOf el.after}
+            ${pkgs.dovecot_pigeonhole}/bin/sievec '${stateDir}/imapsieve/after/${baseNameOf el.after}'
+          ''
+        ) cfg.imapsieve.mailbox}
+
+        ${optionalString (
+          cfg.mailUser != null && cfg.mailGroup != null
+        ) "chown -R '${cfg.mailUser}:${cfg.mailGroup}' '${stateDir}/imapsieve'"}
+      '';
     };
 
     environment.systemPackages = [ dovecotPkg ];
