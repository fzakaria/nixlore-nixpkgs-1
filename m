From: "MithicSpirit" <rpc01234@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tlp: expose package
Date: Tue, 21 Jan 2025 00:33:29 +0000
Message-ID: <375413.patch.dcc7199c4e2c@nixpkgs.nixlore.dev>
In-Reply-To: <375413@nixpkgs.nixlore.dev>
References: <375413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375413/commits/dcc7199c4e2c84bf0ff00732f398ef741f2e969e
X-GitHub-Login: MithicSpirit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This allows viewing and/or modifying the tlp package used by the module,
which is especially important since it might be different from
`pkgs.tlp` due to RDW.
---
 nixos/modules/services/hardware/tlp.nix | 16 +++++++++++-----
 1 file changed, 11 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/services/hardware/tlp.nix b/nixos/modules/services/hardware/tlp.nix
index 53e232a32912..7eeb3836ced0 100644
--- a/nixos/modules/services/hardware/tlp.nix
+++ b/nixos/modules/services/hardware/tlp.nix
@@ -2,7 +2,6 @@
 let
   cfg = config.services.tlp;
   enableRDW = config.networking.networkmanager.enable;
-  tlp = pkgs.tlp.override { inherit enableRDW; };
   # TODO: Use this for having proper parameters in the future
   mkTlpConfig = tlpConfig: lib.generators.toKeyValue {
     mkKeyValue = lib.generators.mkKeyValueDefault {
@@ -41,6 +40,13 @@ in
           DEPRECATED: use services.tlp.settings instead.
         '';
       };
+
+      package = lib.mkOption {
+        type = lib.types.package;
+        default = pkgs.tlp.override { inherit enableRDW; };
+        defaultText = "pkgs.tlp.override { enableRDW = config.networking.networkmanager.enable; }";
+        description = "The tlp package to use.";
+      };
     };
   };
 
@@ -64,10 +70,10 @@ in
       "tlp.conf".text = (mkTlpConfig cfg.settings) + cfg.extraConfig;
     } // lib.optionalAttrs enableRDW {
       "NetworkManager/dispatcher.d/99tlp-rdw-nm".source =
-        "${tlp}/usr/lib/NetworkManager/dispatcher.d/99tlp-rdw-nm";
+        "${cfg.package}/usr/lib/NetworkManager/dispatcher.d/99tlp-rdw-nm";
     };
 
-    environment.systemPackages = [ tlp ];
+    environment.systemPackages = [ cfg.package ];
 
 
     services.tlp.settings = let
@@ -82,13 +88,13 @@ in
       CPU_SCALING_MAX_FREQ_ON_BAT = maybeDefault cfg.cpufreq.max;
     };
 
-    services.udev.packages = [ tlp ];
+    services.udev.packages = [ cfg.package ];
 
     systemd = {
       # use native tlp instead because it can also differentiate between AC/BAT
       services.cpufreq.enable = false;
 
-      packages = [ tlp ];
+      packages = [ cfg.package ];
       # XXX: These must always be disabled/masked according to [1].
       #
       # [1]: https://github.com/linrunner/TLP/blob/a9ada09e0821f275ce5f93dc80a4d81a7ff62ae4/tlp-stat.in#L319
