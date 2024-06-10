From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/phpfpm: Change phpOptions to structural options
Date: Mon, 10 Jun 2024 09:24:52 +0000
Message-ID: <318740.patch.93b72d664bb3@nixpkgs.nixlore.dev>
In-Reply-To: <318740@nixpkgs.nixlore.dev>
References: <318740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318740/commits/93b72d664bb36c51ea1bce9fad4474f0e6ecd399
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2611.section.md   |  3 +
 .../services/web-servers/phpfpm/default.nix   | 95 ++++++++++++++++---
 2 files changed, 87 insertions(+), 11 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index facde96ebd4b..722d369338ec 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -524,6 +524,9 @@ The above example can be migrated via the following structured code block:
 
 - `security.run0.persistentAuth` options have been added to support persistent Authentication of session. Timeout configurable via `security.polkit.settings.Polkitd.ExpirationSeconds`.
 
+- `services.phpfpm.pools.<name>.phpOptions`, `services.phpfpm.phpOptions` and `services.httpd.phpOptions` are now attribute sets instead of strings.
+  Supplying the PHP configuration as strings is still supported for this release but prints a deprecation warning and will be removed in a future release. Please migrate, e.g. `services.phpfpm.pools.<name>.phpOptions = { "date.timezone" = "CET"; };`.
+
 - [`virtualisation.qemu.firmware.enable`](#opt-virtualisation.qemu.firmware.enable) has been added to install QEMU firmware descriptors to {file}`/etc/qemu/firmware`, making the corresponding firmware images discoverable by tools such as `systemd-vmspawn`. By default this exposes the firmware bundled with QEMU. Further firmware can be added via [`virtualisation.qemu.firmware.packages`](#opt-virtualisation.qemu.firmware.packages), for example the new `OVMF-amdsev` and `OVMF-inteltdx` packages, which provide UEFI firmware for AMD SEV-SNP and Intel TDX confidential VMs.
 
 - `boot.loader.systemd-boot` gained support for [Automatic Boot Assessment](https://systemd.io/AUTOMATIC_BOOT_ASSESSMENT/) via the new [`boot.loader.systemd-boot.bootCounting`](#opt-boot.loader.systemd-boot.bootCounting.enable) options, allowing automatic detection of and recovery from bad NixOS generations. As part of this change, boot loader entries on the ESP/XBOOTLDR partition are now named `nixos-<content-hash>.conf` instead of `nixos-generation-<n>.conf`; existing entries are migrated automatically on the next `nixos-rebuild boot`/`switch`.
diff --git a/nixos/modules/services/web-servers/phpfpm/default.nix b/nixos/modules/services/web-servers/phpfpm/default.nix
index 75177c7f9687..50d6e2bd09a9 100644
--- a/nixos/modules/services/web-servers/phpfpm/default.nix
+++ b/nixos/modules/services/web-servers/phpfpm/default.nix
@@ -30,13 +30,30 @@ let
     else
       toString value;
 
+  toKeyValue = generators.toKeyValue {
+    mkKeyValue = generators.mkKeyValueDefault { } " = ";
+  };
+
+  toPhpIni =
+    v: if isString v then v else toKeyValue (filterAttrs (_: v: v != null) v);
+
+  # Combine global and pool-specific phpOptions, supporting both the
+  # deprecated string format and the new attribute set format, including
+  # mixed usage during the migration period.
+  poolPhpIni =
+    poolOpts:
+    if isAttrs cfg.phpOptions && isAttrs poolOpts.phpOptions then
+      toPhpIni (cfg.phpOptions // poolOpts.phpOptions)
+    else
+      (optionalString (toPhpIni cfg.phpOptions != "") (toPhpIni cfg.phpOptions + "\n"))
+      + toPhpIni poolOpts.phpOptions;
+
   fpmCfgFile =
     pool: poolOpts:
     pkgs.writeText "phpfpm-${pool}.conf" ''
       [global]
       ${concatStringsSep "\n" (mapAttrsToList (n: v: "${n} = ${toStr v}") cfg.settings)}
       ${optionalString (cfg.extraConfig != null) cfg.extraConfig}
-
       [${pool}]
       ${concatStringsSep "\n" (mapAttrsToList (n: v: "${n} = ${toStr v}") poolOpts.settings)}
       ${concatStringsSep "\n" (mapAttrsToList (n: v: "env[${n}] = ${toStr v}") poolOpts.phpEnv)}
@@ -47,7 +64,8 @@ let
     poolOpts:
     pkgs.runCommand "php.ini"
       {
-        inherit (poolOpts) phpOptions;
+        inherit (poolOpts) phpPackage;
+        phpOptions = poolPhpIni poolOpts;
         preferLocalBuild = true;
         __structuredAttrs = true;
       }
@@ -96,9 +114,36 @@ let
         };
 
         phpOptions = mkOption {
-          type = types.lines;
+          type =
+            with types;
+            either lines (attrsOf (nullOr (oneOf [
+              bool
+              int
+              float
+              str
+            ])));
+          default = { };
+          example = literalExpression ''
+            {
+              "date.timezone" = "CET";
+            }
+          '';
           description = ''
-            "Options appended to the PHP configuration file {file}`php.ini` used for this PHP-FPM pool."
+            Structured options appended to the PHP configuration file
+            {file}`php.ini` used for this PHP-FPM pool.
+
+            For backwards compatibility, a string in
+            {file}`php.ini` format is also accepted, but deprecated.
+            It will be removed in a future release. Please migrate to
+            the attribute set format:
+
+            ```nix
+            {
+              services.phpfpm.pools.<name>.phpOptions = {
+                "date.timezone" = "CET";
+              };
+            }
+            ```
           '';
         };
 
@@ -169,7 +214,6 @@ let
       config = {
         socket = if poolOpts.listen == "" then "${runtimeDir}/${name}.sock" else poolOpts.listen;
         group = mkDefault poolOpts.user;
-        phpOptions = mkBefore cfg.phpOptions;
 
         settings = mapAttrs (name: mkDefault) {
           listen = poolOpts.socket;
@@ -222,13 +266,36 @@ in
       phpPackage = mkPackageOption pkgs "php" { };
 
       phpOptions = mkOption {
-        type = types.lines;
-        default = "";
-        example = ''
-          date.timezone = "CET"
+        type =
+          with types;
+          either lines (attrsOf (nullOr (oneOf [
+            bool
+            int
+            float
+            str
+          ])));
+        default = { };
+        example = literalExpression ''
+          {
+            "date.timezone" = "CET";
+          }
         '';
         description = ''
-          Options appended to the PHP configuration file {file}`php.ini`.
+          Structured options appended to the PHP configuration file
+          {file}`php.ini`.
+
+          For backwards compatibility, a string in
+          {file}`php.ini` format is also accepted, but deprecated.
+          It will be removed in a future release. Please migrate to
+          the attribute set format:
+
+          ```nix
+          {
+            services.phpfpm.phpOptions = {
+              "date.timezone" = "CET";
+            };
+          }
+          ```
         '';
       };
 
@@ -270,7 +337,13 @@ in
       '') (filterAttrs (pool: poolOpts: poolOpts.extraConfig != null) cfg.pools)
       ++ optional (cfg.extraConfig != null) ''
         Using config.services.phpfpm.extraConfig is deprecated and will become unsupported in a future release. Please migrate your configuration to config.services.phpfpm.settings.
-      '';
+      ''
+      ++ optional (isString cfg.phpOptions) ''
+        Using a string for `services.phpfpm.phpOptions` is deprecated and will become unsupported in a future release. Please migrate to the attribute set format, e.g. `services.phpfpm.phpOptions = { "date.timezone" = "CET"; };`.
+      ''
+      ++ mapAttrsToList (pool: poolOpts: ''
+        Using a string for `services.phpfpm.pools.${pool}.phpOptions` is deprecated and will become unsupported in a future release. Please migrate to the attribute set format, e.g. `services.phpfpm.pools.${pool}.phpOptions = { "date.timezone" = "CET"; };`.
+      '') (filterAttrs (pool: poolOpts: isString poolOpts.phpOptions) cfg.pools);
 
     services.phpfpm.settings = {
       error_log = "syslog";
