From: "linsui" <36977733+linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/firefox: format
Date: Thu, 20 Jun 2024 13:33:35 +0000
Message-ID: <321254.patch.ac3e0dba1244@nixpkgs.nixlore.dev>
In-Reply-To: <321254@nixpkgs.nixlore.dev>
References: <321254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321254/commits/ac3e0dba12443934b0ae18333dfd1aac25145de3
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/firefox.nix | 334 ++++++++++++++++-------------
 1 file changed, 184 insertions(+), 150 deletions(-)

diff --git a/nixos/modules/programs/firefox.nix b/nixos/modules/programs/firefox.nix
index fe3ebf01bf2a..ed874cad74e4 100644
--- a/nixos/modules/programs/firefox.nix
+++ b/nixos/modules/programs/firefox.nix
@@ -1,4 +1,9 @@
-{ pkgs, config, lib, ... }:
+{
+  pkgs,
+  config,
+  lib,
+  ...
+}:
 
 let
   cfg = config.programs.firefox;
@@ -78,7 +83,7 @@ in
 
     wrapperConfig = lib.mkOption {
       type = lib.types.attrs;
-      default = {};
+      default = { };
       description = "Arguments to pass to Firefox wrapper";
     };
 
@@ -99,7 +104,13 @@ in
     };
 
     preferences = lib.mkOption {
-      type = with lib.types; attrsOf (oneOf [ bool int str ]);
+      type =
+        with lib.types;
+        attrsOf (oneOf [
+          bool
+          int
+          str
+        ]);
       default = { };
       description = ''
         Preferences to set from `about:config`.
@@ -112,7 +123,12 @@ in
     };
 
     preferencesStatus = lib.mkOption {
-      type = lib.types.enum [ "default" "locked" "user" "clear" ];
+      type = lib.types.enum [
+        "default"
+        "locked"
+        "user"
+        "clear"
+      ];
       default = "locked";
       description = ''
         The status of `firefox.preferences`.
@@ -127,111 +143,113 @@ in
 
     languagePacks = lib.mkOption {
       # Available languages can be found in https://releases.mozilla.org/pub/firefox/releases/${cfg.package.version}/linux-x86_64/xpi/
-      type = lib.types.listOf (lib.types.enum ([
-        "ach"
-        "af"
-        "an"
-        "ar"
-        "ast"
-        "az"
-        "be"
-        "bg"
-        "bn"
-        "br"
-        "bs"
-        "ca-valencia"
-        "ca"
-        "cak"
-        "cs"
-        "cy"
-        "da"
-        "de"
-        "dsb"
-        "el"
-        "en-CA"
-        "en-GB"
-        "en-US"
-        "eo"
-        "es-AR"
-        "es-CL"
-        "es-ES"
-        "es-MX"
-        "et"
-        "eu"
-        "fa"
-        "ff"
-        "fi"
-        "fr"
-        "fur"
-        "fy-NL"
-        "ga-IE"
-        "gd"
-        "gl"
-        "gn"
-        "gu-IN"
-        "he"
-        "hi-IN"
-        "hr"
-        "hsb"
-        "hu"
-        "hy-AM"
-        "ia"
-        "id"
-        "is"
-        "it"
-        "ja"
-        "ka"
-        "kab"
-        "kk"
-        "km"
-        "kn"
-        "ko"
-        "lij"
-        "lt"
-        "lv"
-        "mk"
-        "mr"
-        "ms"
-        "my"
-        "nb-NO"
-        "ne-NP"
-        "nl"
-        "nn-NO"
-        "oc"
-        "pa-IN"
-        "pl"
-        "pt-BR"
-        "pt-PT"
-        "rm"
-        "ro"
-        "ru"
-        "sat"
-        "sc"
-        "sco"
-        "si"
-        "sk"
-        "skr"
-        "sl"
-        "son"
-        "sq"
-        "sr"
-        "sv-SE"
-        "szl"
-        "ta"
-        "te"
-        "tg"
-        "th"
-        "tl"
-        "tr"
-        "trs"
-        "uk"
-        "ur"
-        "uz"
-        "vi"
-        "xh"
-        "zh-CN"
-        "zh-TW"
-      ]));
+      type = lib.types.listOf (
+        lib.types.enum ([
+          "ach"
+          "af"
+          "an"
+          "ar"
+          "ast"
+          "az"
+          "be"
+          "bg"
+          "bn"
+          "br"
+          "bs"
+          "ca-valencia"
+          "ca"
+          "cak"
+          "cs"
+          "cy"
+          "da"
+          "de"
+          "dsb"
+          "el"
+          "en-CA"
+          "en-GB"
+          "en-US"
+          "eo"
+          "es-AR"
+          "es-CL"
+          "es-ES"
+          "es-MX"
+          "et"
+          "eu"
+          "fa"
+          "ff"
+          "fi"
+          "fr"
+          "fur"
+          "fy-NL"
+          "ga-IE"
+          "gd"
+          "gl"
+          "gn"
+          "gu-IN"
+          "he"
+          "hi-IN"
+          "hr"
+          "hsb"
+          "hu"
+          "hy-AM"
+          "ia"
+          "id"
+          "is"
+          "it"
+          "ja"
+          "ka"
+          "kab"
+          "kk"
+          "km"
+          "kn"
+          "ko"
+          "lij"
+          "lt"
+          "lv"
+          "mk"
+          "mr"
+          "ms"
+          "my"
+          "nb-NO"
+          "ne-NP"
+          "nl"
+          "nn-NO"
+          "oc"
+          "pa-IN"
+          "pl"
+          "pt-BR"
+          "pt-PT"
+          "rm"
+          "ro"
+          "ru"
+          "sat"
+          "sc"
+          "sco"
+          "si"
+          "sk"
+          "skr"
+          "sl"
+          "son"
+          "sq"
+          "sr"
+          "sv-SE"
+          "szl"
+          "ta"
+          "te"
+          "tg"
+          "th"
+          "tl"
+          "tr"
+          "trs"
+          "uk"
+          "ur"
+          "uz"
+          "vi"
+          "xh"
+          "zh-CN"
+          "zh-TW"
+        ])
+      );
       default = [ ];
       description = ''
         The language packs to install.
@@ -251,7 +269,7 @@ in
 
     autoConfigFiles = lib.mkOption {
       type = with lib.types; listOf path;
-      default = [];
+      default = [ ];
       description = ''
         AutoConfig files can be used to set and lock preferences that are not covered
         by the policies.json for Mac and Linux. This method can be used to automatically
@@ -265,7 +283,7 @@ in
     nativeMessagingHosts = ({
       packages = lib.mkOption {
         type = lib.types.listOf lib.types.package;
-        default = [];
+        default = [ ];
         description = ''
           Additional packages containing native messaging hosts that should be made available to Firefox extensions.
         '';
@@ -273,48 +291,64 @@ in
     }) // (builtins.mapAttrs (k: v: lib.mkEnableOption "${v.name} support") nmhOptions);
   };
 
-  config = let
-    forEachEnabledNmh = fn: lib.flatten (lib.mapAttrsToList (k: v: lib.optional cfg.nativeMessagingHosts.${k} (fn k v)) nmhOptions);
-  in lib.mkIf cfg.enable {
-    warnings = forEachEnabledNmh (k: v:
-      "The `programs.firefox.nativeMessagingHosts.${k}` option is deprecated, " +
-      "please add `${v.package.pname}` to `programs.firefox.nativeMessagingHosts.packages` instead."
-    );
-    programs.firefox.nativeMessagingHosts.packages = forEachEnabledNmh (_: v: v.package);
+  config =
+    let
+      forEachEnabledNmh =
+        fn:
+        lib.flatten (
+          lib.mapAttrsToList (k: v: lib.optional cfg.nativeMessagingHosts.${k} (fn k v)) nmhOptions
+        );
+    in
+    lib.mkIf cfg.enable {
+      warnings = forEachEnabledNmh (
+        k: v:
+        "The `programs.firefox.nativeMessagingHosts.${k}` option is deprecated, "
+        + "please add `${v.package.pname}` to `programs.firefox.nativeMessagingHosts.packages` instead."
+      );
+      programs.firefox.nativeMessagingHosts.packages = forEachEnabledNmh (_: v: v.package);
 
-    environment.systemPackages = [
-      (cfg.package.override (old: {
-        extraPrefsFiles = old.extraPrefsFiles or [] ++ cfg.autoConfigFiles ++ [(pkgs.writeText "firefox-autoconfig.js" cfg.autoConfig)];
-        nativeMessagingHosts = old.nativeMessagingHosts or [] ++ cfg.nativeMessagingHosts.packages;
-        cfg = (old.cfg or {}) // cfg.wrapperConfig;
-      }))
-    ];
+      environment.systemPackages = [
+        (cfg.package.override (old: {
+          extraPrefsFiles =
+            old.extraPrefsFiles or [ ]
+            ++ cfg.autoConfigFiles
+            ++ [ (pkgs.writeText "firefox-autoconfig.js" cfg.autoConfig) ];
+          nativeMessagingHosts = old.nativeMessagingHosts or [ ] ++ cfg.nativeMessagingHosts.packages;
+          cfg = (old.cfg or { }) // cfg.wrapperConfig;
+        }))
+      ];
 
-    environment.etc =
-      let
-        policiesJSON = policyFormat.generate "firefox-policies.json" { inherit (cfg) policies; };
-      in
-      lib.mkIf (cfg.policies != { }) {
-        "firefox/policies/policies.json".source = "${policiesJSON}";
-      };
+      environment.etc =
+        let
+          policiesJSON = policyFormat.generate "firefox-policies.json" { inherit (cfg) policies; };
+        in
+        lib.mkIf (cfg.policies != { }) {
+          "firefox/policies/policies.json".source = "${policiesJSON}";
+        };
 
-    # Preferences are converted into a policy
-    programs.firefox.policies = {
-      DisableAppUpdate = true;
-      Preferences = (builtins.mapAttrs
-        (_: value: { Value = value; Status = cfg.preferencesStatus; })
-        cfg.preferences);
-      ExtensionSettings = builtins.listToAttrs (builtins.map
-        (lang: lib.attrsets.nameValuePair
-          "langpack-${lang}@firefox.mozilla.org"
-          {
-            installation_mode = "normal_installed";
-            install_url = "https://releases.mozilla.org/pub/firefox/releases/${cfg.package.version}/linux-x86_64/xpi/${lang}.xpi";
-          }
-        )
-        cfg.languagePacks);
+      # Preferences are converted into a policy
+      programs.firefox.policies = {
+        DisableAppUpdate = true;
+        Preferences = (
+          builtins.mapAttrs (_: value: {
+            Value = value;
+            Status = cfg.preferencesStatus;
+          }) cfg.preferences
+        );
+        ExtensionSettings = builtins.listToAttrs (
+          builtins.map (
+            lang:
+            lib.attrsets.nameValuePair "langpack-${lang}@firefox.mozilla.org" {
+              installation_mode = "normal_installed";
+              install_url = "https://releases.mozilla.org/pub/firefox/releases/${cfg.package.version}/linux-x86_64/xpi/${lang}.xpi";
+            }
+          ) cfg.languagePacks
+        );
+      };
     };
-  };
 
-  meta.maintainers = with lib.maintainers; [ danth linsui ];
+  meta.maintainers = with lib.maintainers; [
+    danth
+    linsui
+  ];
 }
