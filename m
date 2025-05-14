From: "Florian Sesser" <florian@leastauthority.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] tahoe: Align system users' homes with service data directories
Date: Wed, 14 May 2025 21:33:46 +0000
Message-ID: <407172.patch.ea01429f4b63@nixpkgs.nixlore.dev>
In-Reply-To: <407172@nixpkgs.nixlore.dev>
References: <407172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407172/commits/ea01429f4b63bf70dd32af33d86dcabc512ba0de
X-GitHub-Login: hacklschorsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/network-filesystems/tahoe.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/network-filesystems/tahoe.nix b/nixos/modules/services/network-filesystems/tahoe.nix
index ad5975dcefd9..76281c2c5db4 100644
--- a/nixos/modules/services/network-filesystems/tahoe.nix
+++ b/nixos/modules/services/network-filesystems/tahoe.nix
@@ -261,7 +261,7 @@ in
         lib.nameValuePair "tahoe.introducer-${node}" {
           isSystemUser = true;
           group = "tahoe.introducer-${node}";
-          home = "/var/db/tahoe-lafs/introducer-${node}";
+          home = "/var/lib/tahoe-lafs/introducer-${node}";
         }
       );
       users.groups = lib.flip lib.mapAttrs' cfg.introducers (
@@ -365,7 +365,7 @@ in
         lib.nameValuePair "tahoe.${node}" {
           isSystemUser = true;
           group = "tahoe.${node}";
-          home = "/var/db/tahoe-lafs/${node}";
+          home = "/var/lib/tahoe-lafs/${node}";
         }
       );
       users.groups = lib.flip lib.mapAttrs' cfg.nodes (node: _: lib.nameValuePair "tahoe.${node}" { });
