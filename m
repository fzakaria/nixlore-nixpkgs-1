From: "Antonio Gurgel" <antonio@goorzhel.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/k3s: add `registries` option
Date: Wed, 28 Feb 2024 07:36:03 +0000
Message-ID: <292023.patch.2dd814b2d0fc@nixpkgs.nixlore.dev>
In-Reply-To: <292023@nixpkgs.nixlore.dev>
References: <292023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292023/commits/2dd814b2d0fce3ff552e97e78e6b544fdf51f2d7
X-GitHub-Login: Goorzhel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2405.section.md   |  2 ++
 .../modules/services/cluster/k3s/default.nix  | 24 +++++++++++++++++++
 2 files changed, 26 insertions(+)

diff --git a/nixos/doc/manual/release-notes/rl-2405.section.md b/nixos/doc/manual/release-notes/rl-2405.section.md
index b1ca335aecdf..8386825d84a6 100644
--- a/nixos/doc/manual/release-notes/rl-2405.section.md
+++ b/nixos/doc/manual/release-notes/rl-2405.section.md
@@ -641,6 +641,8 @@ The pre-existing [services.ankisyncd](#opt-services.ankisyncd.enable) has been m
 
 - `hardware.pulseaudio` module now sets permission of pulse user home directory to 755 when running in "systemWide" mode. It fixes [issue 114399](https://github.com/NixOS/nixpkgs/issues/114399).
 
+- `services.k3s` now has a `registries` parameter, for configuring [private registries](https://docs.k3s.io/installation/private-registry) or [distributed image mirroring](https://docs.k3s.io/installation/registry-mirror).
+
 - `services.networkmanager.extraConfig` was renamed to `services.networkmanager.settings` and was changed to use the ini type instead of using a multiline string.
 
 - `services.github-runner` module has been removed. To configure a single GitHub Actions Runner refer to `services.github-runners.*`. Note that this will trigger a new runner registration.
diff --git a/nixos/modules/services/cluster/k3s/default.nix b/nixos/modules/services/cluster/k3s/default.nix
index 040cf7640de1..2203814ef4b6 100644
--- a/nixos/modules/services/cluster/k3s/default.nix
+++ b/nixos/modules/services/cluster/k3s/default.nix
@@ -5,6 +5,7 @@ let
   cfg = config.services.k3s;
   removeOption = config: instruction:
     lib.mkRemovedOptionModule ([ "services" "k3s" ] ++ config) instruction;
+  yaml = pkgs.formats.yaml {};
 in
 {
   imports = [
@@ -114,6 +115,26 @@ in
       default = null;
       description = "File path containing the k3s YAML config. This is useful when the config is generated (for example on boot).";
     };
+
+    registries = mkOption {
+      type = types.nullOr yaml.type;
+      default = null;
+      example = {
+        mirrors."docker.io".endpoint = ["https://registry.example.com:5000"];
+        configs."registry.example.com:5000" = {
+          auth = {
+            username = "";
+            password = "";
+          };
+          tls = {
+            cert_file = ./path;
+            key_file = ./path;
+            ca_file = ./path;
+          };
+        };
+      };
+      description = "[Private registry configuration](https://docs.k3s.io/installation/private-registry).";
+    };
   };
 
   # implementation
@@ -140,6 +161,9 @@ in
 
     environment.systemPackages = [ config.services.k3s.package ];
 
+    environment.etc."rancher/k3s/registries.yaml".source =
+      mkIf (cfg.registries != null) (yaml.generate "registries.yaml" cfg.registries);
+
     systemd.services.k3s = {
       description = "k3s service";
       after = [ "firewall.service" "network-online.target" ];
