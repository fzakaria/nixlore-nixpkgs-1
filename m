From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/9] nixos/networking: use new assertions/warnings format
Date: Mon, 16 Sep 2024 18:52:23 +0000
Message-ID: <342372.patch.ea8d27f4d1ac@nixpkgs.nixlore.dev>
In-Reply-To: <342372@nixpkgs.nixlore.dev>
References: <342372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342372/commits/ea8d27f4d1ac781a83f4cfdb6eb42a923f3b2b23
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tasks/network-interfaces-scripted.nix     | 24 ++---
 nixos/modules/tasks/network-interfaces.nix    | 94 ++++++++++---------
 2 files changed, 65 insertions(+), 53 deletions(-)

diff --git a/nixos/modules/tasks/network-interfaces-scripted.nix b/nixos/modules/tasks/network-interfaces-scripted.nix
index 7b96e1efc025..929ff1c7c07c 100644
--- a/nixos/modules/tasks/network-interfaces-scripted.nix
+++ b/nixos/modules/tasks/network-interfaces-scripted.nix
@@ -129,17 +129,19 @@ let
       bond: (filterAttrs (attrName: attr: elem attrName deprecated && attr != null) bond);
   };
 
-  bondWarnings =
-    let
-      oneBondWarnings =
-        bondName: bond: mapAttrsToList (bondText bondName) (bondDeprecation.filterDeprecated bond);
-      bondText =
-        bondName: optName: _:
-        "${bondName}.${optName} is deprecated, use ${bondName}.driverOptions";
-    in
-    {
-      warnings = flatten (mapAttrsToList oneBondWarnings cfg.bonds);
-    };
+  bondWarnings = {
+    warnings.networking.bonds.deprecatedOptions = lib.mapAttrs (
+      bondName: bond:
+      lib.mergeAttrsList (
+        map (optName: {
+          ${optName} = {
+            condition = (cfg.bonds.${bondName}.${optName} or null) != null;
+            message = "${bondName}.${optName} is deprecated, use ${bondName}.driverOptions";
+          };
+        }) bondDeprecation.deprecated
+      )
+    ) cfg.bonds;
+  };
 
   normalConfig = {
     systemd.network.links =
diff --git a/nixos/modules/tasks/network-interfaces.nix b/nixos/modules/tasks/network-interfaces.nix
index 1cb9df1f500b..d10ca0fa69fe 100644
--- a/nixos/modules/tasks/network-interfaces.nix
+++ b/nixos/modules/tasks/network-interfaces.nix
@@ -32,8 +32,6 @@ let
       )
     ) (attrValues cfg.vswitches);
 
-  slaveIfs = map (i: cfg.interfaces.${i}) (filter (i: cfg.interfaces ? ${i}) slaves);
-
   rstpBridges = flip filterAttrs cfg.bridges (_: { rstp, ... }: rstp);
 
   needsMstpd = rstpBridges != { };
@@ -1722,46 +1720,58 @@ in
   meta.maintainers = with lib.maintainers; [ rnhmjoj ];
 
   config = {
-    warnings =
-      (concatMap (i: i.warnings) interfaces)
-      ++ (lib.optional (config.systemd.network.enable && cfg.useDHCP && !cfg.useNetworkd) ''
-        The combination of `systemd.network.enable = true`, `networking.useDHCP = true` and `networking.useNetworkd = false` can cause both networkd and dhcpcd to manage the same interfaces. This can lead to loss of networking. It is recommended you choose only one of networkd (by also enabling `networking.useNetworkd`) or scripting (by disabling `systemd.network.enable`)
-      '');
-
-    assertions =
-      (forEach interfaces (i: {
-        # With the linux kernel, interface name length is limited by IFNAMSIZ
-        # to 16 bytes, including the trailing null byte.
-        # See include/linux/if.h in the kernel sources
-        assertion = stringLength i.name < 16;
-        message = ''
-          The name of networking.interfaces."${i.name}" is too long, it needs to be less than 16 characters.
-        '';
-      }))
-      ++ (forEach slaveIfs (i: {
-        assertion = i.ipv4.addresses == [ ] && i.ipv6.addresses == [ ];
-        message = ''
-          The networking.interfaces."${i.name}" must not have any defined ips when it is a slave.
-        '';
-      }))
-      ++ (forEach interfaces (i: {
-        assertion = i.tempAddress != "disabled" -> cfg.enableIPv6;
-        message = ''
-          Temporary addresses are only needed when IPv6 is enabled.
-        '';
-      }))
-      ++ (forEach interfaces (i: {
-        assertion = (i.virtual && i.virtualType == "tun") -> i.macAddress == null;
-        message = ''
-          Setting a MAC Address for tun device ${i.name} isn't supported.
-        '';
-      }))
-      ++ [
-        {
-          assertion = cfg.hostId == null || (stringLength cfg.hostId == 8 && isHexString cfg.hostId);
-          message = "Invalid value given to the networking.hostId option.";
-        }
-      ];
+    warnings.networking.interfaces = lib.mapAttrs (
+      _: i: removeAttrs i.warnings [ "__flattened" ]
+    ) cfg.interfaces;
+    warnings.networking.systemdNetworkdDhcpdClash = {
+      condition = config.systemd.network.enable && cfg.useDHCP && !cfg.useNetworkd;
+      message = ''
+        The combination of `systemd.network.enable = true`, `networking.useDHCP = true` and `networking.useNetworkd = false`
+        can cause both networkd and dhcpcd to manage the same interfaces. This can lead to loss of networking.
+        It is recommended you choose only one of networkd (by also enabling `networking.useNetworkd`) or scripting
+        (by disabling `systemd.network.enable`)
+      '';
+    };
+
+    assertions.networking.interfaces = lib.flip lib.mapAttrs cfg.interfaces (
+      iName: iCfg: {
+        nameLessThan16Chars = {
+          # With the linux kernel, interface name length is limited by IFNAMSIZ
+          # to 16 bytes, including the trailing null byte.
+          # See include/linux/if.h in the kernel sources
+          assertion = stringLength iName < 16;
+          message = ''
+            The name of networking.interfaces."${iName}" is too long, it needs to be less than 16 characters.
+          '';
+        };
+
+        slaveInterfacesMustNotHaveIpAddresses = {
+          assertion = elem iName slaves -> (iCfg.ipv4.addresses == [ ] && iCfg.ipv6.addresses == [ ]);
+          message = ''
+            The networking.interfaces."${iName}" must not have any defined ips when it is a slave.
+          '';
+        };
+
+        tempAddressOnlyForIpv6 = {
+          assertion = iCfg.tempAddress != "disabled" -> cfg.enableIPv6;
+          message = ''
+            Temporary addresses are only needed when IPv6 is enabled.
+          '';
+        };
+
+        noMacAddressForTunDevices = {
+          assertion = (iCfg.virtual && iCfg.virtualType == "tun") -> iCfg.macAddress == null;
+          message = ''
+            Setting a MAC Address for tun device ${iName} isn't supported.
+          '';
+        };
+      }
+    );
+
+    assertions.networking.validHostId = {
+      assertion = cfg.hostId == null || (stringLength cfg.hostId == 8 && isHexString cfg.hostId);
+      message = "Invalid value given to the networking.hostId option.";
+    };
 
     boot.kernelModules =
       [ ]
