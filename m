From: "Fernando Rodrigues" <alpha@sigmasquadron.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] nixos/xen: init Domain 0 xl configuration module
Date: Sun, 08 Dec 2024 22:33:44 +0000
Message-ID: <363388.patch.10f0e40444ea@nixpkgs.nixlore.dev>
In-Reply-To: <363388@nixpkgs.nixlore.dev>
References: <363388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363388/commits/10f0e40444eae7703ba99be53d4d9c65d8c21caa
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Fernando Rodrigues <alpha@sigmasquadron.net>
---
 doc/manpage-urls.json                     |  4 +-
 nixos/modules/virtualisation/xen/dom0.nix |  2 +-
 nixos/modules/virtualisation/xen/xl.nix   | 56 +++++++++++++++++++++++
 3 files changed, 60 insertions(+), 2 deletions(-)
 create mode 100644 nixos/modules/virtualisation/xen/xl.nix

diff --git a/doc/manpage-urls.json b/doc/manpage-urls.json
index 4533ec2743f7..46c05a59475b 100644
--- a/doc/manpage-urls.json
+++ b/doc/manpage-urls.json
@@ -326,5 +326,7 @@
   "user@.service(5)": "https://www.freedesktop.org/software/systemd/man/user@.service.html",
   "userdbctl(1)": "https://www.freedesktop.org/software/systemd/man/userdbctl.html",
   "vconsole.conf(5)": "https://www.freedesktop.org/software/systemd/man/vconsole.conf.html",
-  "veritytab(5)": "https://www.freedesktop.org/software/systemd/man/veritytab.html"
+  "veritytab(5)": "https://www.freedesktop.org/software/systemd/man/veritytab.html",
+  "xl.cfg(5)": "https://xenbits.xen.org/docs/unstable/man/xl.cfg.5.html",
+  "xl.conf(5)": "https://xenbits.xen.org/docs/unstable/man/xl.conf.5.html"
 }
diff --git a/nixos/modules/virtualisation/xen/dom0.nix b/nixos/modules/virtualisation/xen/dom0.nix
index 1ed1f74e0429..fceaea630fba 100644
--- a/nixos/modules/virtualisation/xen/dom0.nix
+++ b/nixos/modules/virtualisation/xen/dom0.nix
@@ -34,6 +34,7 @@ in
   imports = [
     ./oxenstored.nix
     ./efi.nix
+    ./xl.nix
     (mkRemovedOptionModule [
       "virtualisation"
       "xen"
@@ -243,7 +244,6 @@ in
       etc =
         # Set up Xen Domain 0 configuration files.
         {
-          "xen/xl.conf".source = "${cfg.package}/etc/xen/xl.conf"; # TODO: Add options to configure xl.conf declaratively. It's worth considering making a new "xl value" type, as it could be reused to produce xl.cfg (domain definition) files.
           "xen/scripts-xen" = {
             source = "${cfg.package}/etc/xen/scripts/*";
             target = "xen/scripts";
diff --git a/nixos/modules/virtualisation/xen/xl.nix b/nixos/modules/virtualisation/xen/xl.nix
new file mode 100644
index 000000000000..55a2ccf500e5
--- /dev/null
+++ b/nixos/modules/virtualisation/xen/xl.nix
@@ -0,0 +1,56 @@
+# Xen Project Hypervisor Domain 0 libxenlight configuration
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+
+let
+  inherit (lib) mkIf mkOption attrByPath;
+
+  cfg = config.virtualisation.xen;
+
+  settingsFormat = pkgs.formats.xenLight { type = "conf"; };
+in
+{
+  ## Interface ##
+
+  options.virtualisation.xen = {
+    settings = mkOption {
+      inherit (settingsFormat) type;
+      default = { };
+      example = {
+        autoballoon = "off";
+        bootloader_restrict = false;
+        lockfile = "/run/lock/xen/xl";
+        max_grant_version = 256;
+        "vif.default.bridge" = "xenbr0";
+        "vm.hvm.cpumask" = [
+          "2"
+          "3-8,^5"
+        ];
+      };
+      description = ''
+        The contents of the `/etc/xen/xl.conf` file.
+        See {manpage}`xl.conf(5)` for available configuration options.
+      '';
+    };
+  };
+
+  ## Implementation ##
+
+  config = mkIf cfg.enable {
+    assertions = [
+      {
+        assertion =
+          (cfg.dom0Resources.memory != 0) -> ((attrByPath [ "autoballoon" ] "auto" cfg.settings) != "on");
+        message = ''
+          Upstream Xen strongly recommends that autoballoon be set to "off" or "auto" if
+          virtualisation.xen.dom0Resources.memory is limiting the total Domain 0 memory.
+        '';
+      }
+    ];
+    environment.etc."xen/xl.conf".source = settingsFormat.generate "xl.conf" cfg.settings;
+  };
+}
