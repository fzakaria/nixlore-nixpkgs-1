From: "Gabriel Arazas" <foodogsquared@foodogsquared.one>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/distrobox: init
Date: Fri, 20 Oct 2023 09:16:58 +0000
Message-ID: <262242.patch.e8917eeb21ea@nixpkgs.nixlore.dev>
In-Reply-To: <262242@nixpkgs.nixlore.dev>
References: <262242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262242/commits/e8917eeb21ea35882662ca3516bca8bf94b0f2df
X-GitHub-Login: foo-dogsquared
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2311.section.md   |   2 +
 nixos/modules/module-list.nix                 |   1 +
 nixos/modules/programs/distrobox.nix          | 103 ++++++++++++++++++
 3 files changed, 106 insertions(+)
 create mode 100644 nixos/modules/programs/distrobox.nix

diff --git a/nixos/doc/manual/release-notes/rl-2311.section.md b/nixos/doc/manual/release-notes/rl-2311.section.md
index 2368480d045b..c327fc3ea0f6 100644
--- a/nixos/doc/manual/release-notes/rl-2311.section.md
+++ b/nixos/doc/manual/release-notes/rl-2311.section.md
@@ -113,6 +113,8 @@
 
 - [virt-manager](https://virt-manager.org/), an UI for managing virtual machines in libvirt, is now available as `programs.virt-manager`.
 
+- [Distrobox](https://github.com/89luca89/distrobox), a tool for creating tightly integrated containers with the home directory, is available to be configured at [programs.distrobox](#opt-programs.distrobox.enable).
+
 ## Backward Incompatibilities {#sec-release-23.11-incompatibilities}
 
 - `network-online.target` has been fixed to no longer time out for systems with `networking.useDHCP = true` and `networking.useNetworkd = true`.
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 2c06f4931725..1041a878b545 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -163,6 +163,7 @@
   ./programs/dconf.nix
   ./programs/digitalbitbox/default.nix
   ./programs/direnv.nix
+  ./programs/distrobox.nix
   ./programs/dmrconfig.nix
   ./programs/droidcam.nix
   ./programs/ecryptfs.nix
diff --git a/nixos/modules/programs/distrobox.nix b/nixos/modules/programs/distrobox.nix
new file mode 100644
index 000000000000..33824f55ed78
--- /dev/null
+++ b/nixos/modules/programs/distrobox.nix
@@ -0,0 +1,103 @@
+{ config, lib, pkgs, ... }:
+
+let
+  cfg = config.programs.distrobox;
+
+  # Since it's in POSIX sh so we'll quote everything as much as possible.
+  # Ideally, we'll go with single-quoted strings but this prevents dynamic
+  # values with shell expansions.
+  toDistroboxConf = lib.generators.toKeyValue {
+    listsAsDuplicateKeys = false;
+    mkKeyValue = lib.generators.mkKeyValueDefault {
+      mkValueString = v:
+        if v == true then "1"
+        else if v == false then "0"
+        else if lib.isString v then ''"${v}"''
+        else if lib.isPath v then lib.escapeShellArg v
+        else if lib.isList v then ''"${lib.concatStringsSep " " v}"''
+        else lib.generators.mkValueStringDefault { } v;
+    } "=";
+  };
+
+  distroboxConf = { }: {
+    type = with lib.types;
+      let
+        valueType = (oneOf [
+          bool
+          float
+          int
+          path
+          str
+          (listOf valueType)
+        ]) // {
+          description = "Distrobox config value";
+        };
+      in
+      attrsOf valueType;
+
+    generate = name: value: pkgs.writeText name (toDistroboxConf value);
+  };
+
+  settingsFormat = distroboxConf { };
+
+  settingsFile = pkgs.writeText "distrobox-settings" ''
+    ${toDistroboxConf cfg.settings}
+    ${cfg.extraConfig}
+  '';
+in
+{
+  meta.maintainers = with lib.maintainers; [ foo-dogsquared ];
+
+  options.programs.distrobox = {
+    enable = lib.mkEnableOption "Distrobox";
+
+    package = lib.mkPackageOption pkgs "distrobox" { };
+
+    settings = lib.mkOption {
+      type = settingsFormat.type;
+      default = { };
+      description = ''
+        System-wide settings for Distrobox to be generated at
+        {file}`/etc/distrobox/distrobox.conf`.
+
+        For more options, you could look at the list of variables and their
+        default values from the source code of each Distrobox command [such as
+        the ones from
+        `distrobox-create`](https://github.com/89luca89/distrobox/blob/9309e1ebe5c70fd1f9b5286fd3a76f3e7bd995bd/distrobox-create#L48-L76).
+
+        ::: {.note}
+        You don't have surround the string values with double quotes since the
+        module will add them for you.
+        :::
+      '';
+      example = lib.literalExpression ''
+        {
+          container_additional_volumes = [
+            "/nix/store:/nix/store:r"
+            "/etc/profiles/per-user:/etc/profiles/per-user:r"
+          ];
+
+          container_image_default = "registry.opensuse.org/opensuse/distrobox-packaging:latest";
+          container_command = "sh -norc";
+          unshare_ipc = true;
+          unshare_netns = true;
+        }
+      '';
+    };
+
+    extraConfig = lib.mkOption {
+      type = lib.types.lines;
+      default = "";
+      description = ''
+        Extra configuration to be appended to
+        {file}`/etc/distrobox/distrobox.conf`.
+      '';
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    environment.systemPackages = [ cfg.package ];
+
+    environment.etc."distrobox/distrobox.conf".source = settingsFile;
+  };
+}
