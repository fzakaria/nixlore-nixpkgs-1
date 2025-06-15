From: "Pratham Patel" <prathampatel@thefossguy.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/systemd-user: add options to enable/modify PATH
Date: Sun, 15 Jun 2025 07:37:00 +0000
Message-ID: <416896.patch.670bd754d7f8@nixpkgs.nixlore.dev>
In-Reply-To: <416896@nixpkgs.nixlore.dev>
References: <416896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416896/commits/670bd754d7f85a97d099e17b5e9d06eb35e25121
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Missing and/or incorrect $PATH in the systemd user session can cause
XDG-related operations like `xdg-open` to fail because said default
application was not in any of the paths "discoverable" by the user
session of systemd.

Two options are added here. One option is a list of strings, which are
the paths to be added to $PATH. And another option is a toggle to
weather add said paths to systemd's default environment (intended for
units managed by systemd).

**This commit does not modify existing behaviour.** But it _should_.
---
 nixos/modules/system/boot/systemd/user.nix | 28 ++++++++++++++++++++++
 1 file changed, 28 insertions(+)

diff --git a/nixos/modules/system/boot/systemd/user.nix b/nixos/modules/system/boot/systemd/user.nix
index 8f1d92c409b3..9af664c66f84 100644
--- a/nixos/modules/system/boot/systemd/user.nix
+++ b/nixos/modules/system/boot/systemd/user.nix
@@ -14,6 +14,12 @@ let
 
   systemd = config.systemd.package;
 
+  # No need to have duplicate paths in PATH
+  uniquePATHs = lib.lists.unique config.systemd.user.config.DefaultEnvironment.paths;
+  # We do this to ensure that `$PATH` is at the very end
+  uniquePATHsWithoutPATH = lib.lists.remove "$PATH" uniquePATHs;
+  finalUniquePATHs = uniquePATHsWithoutPATH ++ [ "$PATH" ];
+
   inherit (systemdUtils.lib)
     makeUnit
     generateUnits
@@ -66,6 +72,27 @@ let
 in
 {
   options = {
+    systemd.user.config.populatePATH = mkEnableOption ''
+      Weather to add the paths populated in the option
+      {option}`systemd.user.config.DefaultEnvironment.paths` to the
+      user's systemd config.
+    '';
+
+    systemd.user.config.DefaultEnvironment.paths = mkOption {
+      type = types.listOf types.str;
+      example = lib.literalExpression ''[ "%h/.nix-profile/bin" ]'';
+      default = [
+        "/run/wrappers/bin"
+        "/etc/profiles/per-user/%u/bin"
+        "/nix/var/nix/profiles/default/bin"
+        "/run/current-system/sw/bin"
+      ];
+      description = ''
+        The paths to include in the PATH environment variable for the
+        systemd units for the user.
+      '';
+    };
+
     systemd.user.extraConfig = mkOption {
       default = "";
       type = types.lines;
@@ -197,6 +224,7 @@ in
 
       "systemd/user.conf".text = ''
         [Manager]
+        ${lib.strings.optionalString config.systemd.user.config.populatePATH ''DefaultEnvironment="PATH=${lib.strings.concatStringsSep ":" finalUniquePATHs}"''}
         ${cfg.extraConfig}
       '';
     };
