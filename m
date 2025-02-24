From: =?utf-8?q?=C3=A9clairevoyant?= <848000+eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/inputMethod: remove deprecated option
Date: Mon, 24 Feb 2025 14:36:39 +0000
Message-ID: <384782.patch.57e62918f555@nixpkgs.nixlore.dev>
In-Reply-To: <384782@nixpkgs.nixlore.dev>
References: <384782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384782/commits/57e62918f555096973255861331d5a7177b6d149
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-1909.section.md   |  2 +-
 .../manual/release-notes/rl-2205.section.md   |  2 +-
 .../manual/release-notes/rl-2505.section.md   |  2 ++
 nixos/modules/i18n/input-method/default.nix   | 26 +++++++------------
 4 files changed, 14 insertions(+), 18 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-1909.section.md b/nixos/doc/manual/release-notes/rl-1909.section.md
index 49fc98c313ac..ab34998ecfb4 100644
--- a/nixos/doc/manual/release-notes/rl-1909.section.md
+++ b/nixos/doc/manual/release-notes/rl-1909.section.md
@@ -162,7 +162,7 @@ When upgrading from a previous release, please be aware of the following incompa
 
 - By default, prometheus exporters are now run with `DynamicUser` enabled. Exporters that need a real user, now run under a separate user and group which follow the pattern `<exporter-name>-exporter`, instead of the previous default `nobody` and `nogroup`. Only some exporters are affected by the latter, namely the exporters `dovecot`, `node`, `postfix` and `varnish`.
 
-- The `ibus-qt` package is not installed by default anymore when [i18n.inputMethod.enabled](options.html#opt-i18n.inputMethod.enabled) is set to `ibus`. If IBus support in Qt 4.x applications is required, add the `ibus-qt` package to your [environment.systemPackages](options.html#opt-environment.systemPackages) manually.
+- The `ibus-qt` package is not installed by default anymore when `i18n.inputMethod.enabled` is set to `ibus`. If IBus support in Qt 4.x applications is required, add the `ibus-qt` package to your [environment.systemPackages](options.html#opt-environment.systemPackages) manually.
 
 - The CUPS Printing service now uses socket-based activation by default, only starting when needed. The previous behavior can be restored by setting `services.cups.startWhenNeeded` to `false`.
 
diff --git a/nixos/doc/manual/release-notes/rl-2205.section.md b/nixos/doc/manual/release-notes/rl-2205.section.md
index 486b5f542ff4..6e721ba1eed5 100644
--- a/nixos/doc/manual/release-notes/rl-2205.section.md
+++ b/nixos/doc/manual/release-notes/rl-2205.section.md
@@ -852,7 +852,7 @@ In addition to numerous new and upgraded packages, this release has the followin
   was added in order to automatically run XDG autostart files for sessions without a desktop manager.
   This replaces helpers like the `dex` package.
 
-- When setting [i18n.inputMethod.enabled](#opt-i18n.inputMethod.enabled) to `fcitx5`,
+- When setting `i18n.inputMethod.enabled` to `fcitx5`,
   it no longer creates corresponding systemd user services.
   It now relies on XDG autostart files to start and work properly in your desktop sessions.
   If you are using only a window manager without a desktop manager, you need to enable
diff --git a/nixos/doc/manual/release-notes/rl-2505.section.md b/nixos/doc/manual/release-notes/rl-2505.section.md
index 3ab1a6d34872..255688d3f67f 100644
--- a/nixos/doc/manual/release-notes/rl-2505.section.md
+++ b/nixos/doc/manual/release-notes/rl-2505.section.md
@@ -397,6 +397,8 @@
   +extraCreateArgs+=("--exclude" "/some/path")
   ```
 
+- `i18n.inputMethod.enabled` has been removed after deprecation in the prior release; set `i18n.inputMethod.enable = true;` and use `i18n.inputMethod.type` instead.
+
 - `programs.xonsh.package` now gets overridden internally with `extraPackages` to support `programs.xonsh.extraPackages`. See `programs.xonsh.extraPackages` for more details.
 
 - `services.nitter.guestAccounts` has been renamed to `services.nitter.sessionsFile`, for consistency with upstream. The file format is unchanged.
diff --git a/nixos/modules/i18n/input-method/default.nix b/nixos/modules/i18n/input-method/default.nix
index 884bac80f1b2..2f3cd78682d0 100644
--- a/nixos/modules/i18n/input-method/default.nix
+++ b/nixos/modules/i18n/input-method/default.nix
@@ -50,22 +50,11 @@ in
 {
   options.i18n = {
     inputMethod = {
-      enable = lib.mkEnableOption "an additional input method type" // {
-        default = cfg.enabled != null;
-        defaultText = lib.literalMD "`true` if the deprecated option `enabled` is set, false otherwise";
-      };
-
-      enabled = lib.mkOption {
-        type = lib.types.nullOr allowedTypes;
-        default = null;
-        example = "fcitx5";
-        description = "Deprecated - use `type` and `enable = true` instead";
-      };
+      enable = lib.mkEnableOption "an additional input method type";
 
       type = lib.mkOption {
         type = lib.types.nullOr allowedTypes;
-        default = cfg.enabled;
-        defaultText = lib.literalMD "The value of the deprecated option `enabled`, defaulting to null";
+        default = null;
         example = "fcitx5";
         description = ''
           Select the enabled input method. Input methods is a software to input symbols that are not available on standard input devices.
@@ -100,10 +89,15 @@ in
     };
   };
 
+  imports = [
+    (lib.mkRemovedOptionModule [
+      "i18n"
+      "inputMethod"
+      "enabled"
+    ] "Set i18n.inputMethod.enable = true; and use i18n.inputMethod.type instead")
+  ];
+
   config = lib.mkIf cfg.enable {
-    warnings =
-      lib.optional (cfg.enabled != null)
-        "i18n.inputMethod.enabled will be removed in a future release. Please use .type, and .enable = true instead";
     environment.systemPackages =
       [
         cfg.package
