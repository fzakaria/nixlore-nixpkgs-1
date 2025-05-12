From: "benaryorg" <binary@benary.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/containers: mtu setting for veths
Date: Mon, 12 May 2025 03:39:19 +0000
Message-ID: <406339.patch.1f0b2cef2fe5@nixpkgs.nixlore.dev>
In-Reply-To: <406339@nixpkgs.nixlore.dev>
References: <406339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406339/commits/1f0b2cef2fe5a6578f3850d5e0d4bebd010f9244
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Allowing to specify the MTU for veths makes it possible to use jumbo frames, as well as to forego MSS clamping in setups where either is needed.
To be noted here is that the MTU for veths is in fact relevant, unlike the loopback interface (which is weird about MTUs), or e.g. the link speed which seems to be purely CPU bound for veths.
Since MTUs are a relatively common thing (VPNs being ubiquitous these days) which can cause connectivity issues when MSS clamping isn't performed (something that works *most* of the time, but which many people may not be aware of) this options seems warranted.

Since the conditions for setting up the interface in most places are that an address is provided either on the host side or the guest side, this change enables using that mechanic but without an address.
This can be useful in environment where the interface is configured via a network manager on both sides of the pair.
Basically; setting the MTU alone is now sufficient to have the NixOS scripts handle the interface, but not configure addresses or routes on it, in case a user wants to manage those settings themselves.
For everyone using the address built-in mechanics it merely allows to specify the MTU.

The envvar for private users in the nspawn call is moved up so that the network options are grouped together.

Signed-off-by: benaryorg <binary@benary.org>
---
 .../virtualisation/nixos-containers.nix       | 39 +++++++++++++++++--
 1 file changed, 35 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/virtualisation/nixos-containers.nix b/nixos/modules/virtualisation/nixos-containers.nix
index a952e64c5b65..6008cb9a1fa4 100644
--- a/nixos/modules/virtualisation/nixos-containers.nix
+++ b/nixos/modules/virtualisation/nixos-containers.nix
@@ -27,6 +27,10 @@ let
       renderExtraVeth = (
         name: cfg: ''
           echo "Bringing ${name} up"
+          ${optionalString (cfg.mtu != null) ''
+            echo "Setting MTU for ${name}"
+            ip link set dev ${name} mtu ${builtins.toString cfg.mtu}
+          ''}
           ip link set dev ${name} up
           ${optionalString (cfg.localAddress != null) ''
             echo "Setting ip for ${name}"
@@ -56,13 +60,18 @@ let
       # Initialise the container side of the veth pair.
       if [[ -n "''${HOST_ADDRESS-}" ]]   || [[ -n "''${HOST_ADDRESS6-}" ]]  ||
          [[ -n "''${LOCAL_ADDRESS-}" ]]  || [[ -n "''${LOCAL_ADDRESS6-}" ]] ||
-         [[ -n "''${HOST_BRIDGE-}" ]]    || [[ -n "''${LOCAL_MAC_ADDRESS-}" ]]; then
+         [[ -n "''${HOST_BRIDGE-}" ]]    || [[ -n "''${LOCAL_MAC_ADDRESS-}" ]] ||
+         [[ -n "''${NET_MTU-}" ]]; then
         ip link set host0 name eth0
 
         if [[ -n "''${LOCAL_MAC_ADDRESS-}" ]]; then
           ip link set dev eth0 address "$LOCAL_MAC_ADDRESS"
         fi
 
+        if [[ -n "''${NET_MTU-}" ]]; then
+          ip link set dev eth0 mtu "$NET_MTU"
+        fi
+
         ip link set dev eth0 up
 
         if [[ -n "''${LOCAL_ADDRESS-}" ]]; then
@@ -206,8 +215,9 @@ let
       --bind="/nix/var/nix/profiles/per-container/$INSTANCE:/nix/var/nix/profiles$NIX_BIND_OPT" \
       --bind="/nix/var/nix/gcroots/per-container/$INSTANCE:/nix/var/nix/gcroots$NIX_BIND_OPT" \
       ${optionalString (!cfg.ephemeral) "--link-journal=try-guest"} \
-      --setenv PRIVATE_NETWORK="''${PRIVATE_NETWORK-}" \
       --setenv PRIVATE_USERS="''${PRIVATE_USERS-}" \
+      --setenv PRIVATE_NETWORK="''${PRIVATE_NETWORK-}" \
+      --setenv NET_MTU="''${NET_MTU-}" \
       --setenv HOST_BRIDGE="''${HOST_BRIDGE-}" \
       --setenv HOST_ADDRESS="''${HOST_ADDRESS-}" \
       --setenv LOCAL_ADDRESS="''${LOCAL_ADDRESS-}" \
@@ -236,7 +246,8 @@ let
     machinectl terminate "$INSTANCE" 2> /dev/null || true
 
     if [[ -n "''${HOST_ADDRESS-}" ]]  || [[ -n "''${LOCAL_ADDRESS-}" ]] ||
-       [[ -n "''${HOST_ADDRESS6-}" ]] || [[ -n "''${LOCAL_ADDRESS6-}" ]]; then
+       [[ -n "''${HOST_ADDRESS6-}" ]] || [[ -n "''${LOCAL_ADDRESS6-}" ]] ||
+       [[ -n "''${NET_MTU-}" ]]; then
       ip link del dev "ve-$INSTANCE" 2> /dev/null || true
       ip link del dev "vb-$INSTANCE" 2> /dev/null || true
     fi
@@ -269,6 +280,9 @@ let
         else
           ''
             echo "Bring ${name} up"
+            ${optionalString (cfg.mtu != null) ''
+              ip link set dev "${name}" mtu ${builtins.toString cfg.mtu}
+            ''}
             ip link set dev "${name}" up
             # Set IPs and routes for ${name}
             ${optionalString (cfg.hostAddress != null) ''
@@ -287,9 +301,13 @@ let
     in
     ''
       if [[ -n "''${HOST_ADDRESS-}" ]]  || [[ -n "''${LOCAL_ADDRESS-}" ]] ||
-         [[ -n "''${HOST_ADDRESS6-}" ]] || [[ -n "''${LOCAL_ADDRESS6-}" ]]; then
+         [[ -n "''${HOST_ADDRESS6-}" ]] || [[ -n "''${LOCAL_ADDRESS6-}" ]] ||
+         [[ -n "''${NET_MTU-}" ]]; then
         if [[ -z "''${HOST_BRIDGE-}" ]]; then
           ifaceHost=ve-$INSTANCE
+          if [[ -n "''${NET_MTU-}" ]]; then
+            ip link set dev "$ifaceHost" mtu "$NET_MTU"
+          fi
           ip link set dev "$ifaceHost" up
 
           ${ipcall cfg "ip addr" "HOST_ADDRESS" "hostAddress"}
@@ -452,6 +470,16 @@ let
       '';
     };
 
+    mtu = mkOption {
+      type = types.nullOr types.int;
+      default = null;
+      example = 1500;
+      description = ''
+        The MTU to be assigned to the interface.
+        (Not used when hostBridge is set.)
+      '';
+    };
+
     hostAddress = mkOption {
       type = types.nullOr types.str;
       default = null;
@@ -1123,6 +1151,9 @@ in
                   ${optionalString (length cfg.forwardPorts > 0) ''
                     HOST_PORT=${concatStringsSep "," (map mkPortStr cfg.forwardPorts)}
                   ''}
+                  ${optionalString (cfg.mtu != null) ''
+                    NET_MTU=${builtins.toString cfg.mtu}
+                  ''}
                   ${optionalString (cfg.hostAddress != null) ''
                     HOST_ADDRESS=${cfg.hostAddress}
                   ''}
