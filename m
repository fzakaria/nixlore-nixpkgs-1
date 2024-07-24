From: =?utf-8?q?Andr=C3=A9_Vitor_de_Lima_Matos?= <andre.vmatos@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] firewall/nat: use --or-mark and mask to allow other marks to coexist on packets
Date: Wed, 24 Jul 2024 19:43:59 +0000
Message-ID: <329728.patch.c6acf65d9dc5@nixpkgs.nixlore.dev>
In-Reply-To: <329728@nixpkgs.nixlore.dev>
References: <329728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329728/commits/c6acf65d9dc5f425cf2b6b39d3d2fe06d5487af7
X-GitHub-Login: andrevmatos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/nat-iptables.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/networking/nat-iptables.nix b/nixos/modules/services/networking/nat-iptables.nix
index 804dc0e0340c..e0296c263b41 100644
--- a/nixos/modules/services/networking/nat-iptables.nix
+++ b/nixos/modules/services/networking/nat-iptables.nix
@@ -55,7 +55,7 @@ let
       # mark packets coming from the internal interfaces.
       ${concatMapStrings (iface: ''
         ${iptables} -w -t nat -A nixos-nat-pre \
-          -i '${iface}' -j MARK --set-mark 1
+          -i '${iface}' -j MARK --or-mark 1
         ${iptables} -w -t filter -A nixos-filter-forward \
           -i '${iface}' ${
             optionalString (cfg.externalInterface != null) "-o ${cfg.externalInterface}"
@@ -64,7 +64,7 @@ let
 
       # NAT the marked packets.
       ${optionalString (cfg.internalInterfaces != [ ]) ''
-        ${iptables} -w -t nat -A nixos-nat-post -m mark --mark 1 \
+        ${iptables} -w -t nat -A nixos-nat-post -m mark --mark 1/1 \
           ${optionalString (cfg.externalInterface != null) "-o ${cfg.externalInterface}"} ${dest}
       ''}
 
