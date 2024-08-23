From: "Nessdoor" <entropy.overseer@entropic.network>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nixos/openafsServer: run nixfmt
Date: Fri, 23 Aug 2024 14:32:08 +0000
Message-ID: <336793.patch.1244dd08a938@nixpkgs.nixlore.dev>
In-Reply-To: <336793@nixpkgs.nixlore.dev>
References: <336793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336793/commits/1244dd08a938605feb7d72f87fbbdcceec6d78f2
X-GitHub-Login: nessdoor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../network-filesystems/openafs/server.nix    | 49 ++++++++++---------
 1 file changed, 25 insertions(+), 24 deletions(-)

diff --git a/nixos/modules/services/network-filesystems/openafs/server.nix b/nixos/modules/services/network-filesystems/openafs/server.nix
index 1cfe84e910d8..a03a1df4c43c 100644
--- a/nixos/modules/services/network-filesystems/openafs/server.nix
+++ b/nixos/modules/services/network-filesystems/openafs/server.nix
@@ -351,32 +351,33 @@ in
         after = [ "network.target" ];
         wantedBy = [ "multi-user.target" ];
         restartIfChanged = false;
-        unitConfig.ConditionPathExists = [
-          "|/etc/openafs/server/KeyFileExt"
-        ];
-        preStart = ''
-          mkdir -m 0755 -p /var/openafs
-          ${optionalString (netInfo != null) "cp ${netInfo} /var/openafs/netInfo"}
-          ${optionalString useBuCellServDB "cp ${buCellServDB}"}
-        '' + lib.optionalString (cfg.privilegedAdministrators != null) ''
-          rm -f /etc/openafs/server/UserList
-        '';
+        unitConfig.ConditionPathExists = [ "|/etc/openafs/server/KeyFileExt" ];
+        preStart =
+          ''
+            mkdir -m 0755 -p /var/openafs
+            ${optionalString (netInfo != null) "cp ${netInfo} /var/openafs/netInfo"}
+            ${optionalString useBuCellServDB "cp ${buCellServDB}"}
+          ''
+          + lib.optionalString (cfg.privilegedAdministrators != null) ''
+            rm -f /etc/openafs/server/UserList
+          '';
         serviceConfig =
           let
-            bosAddr = if (cfg.advertisedAddresses != [ ])
-                      then builtins.head cfg.advertisedAddresses
-                      else "localhost";
-          in {
-          ExecStart = "${openafsBin}/bin/bosserver -nofork";
-          ExecStartPost = mkIf (cfg.privilegedAdministrators != null)
-            (pkgs.writeShellScript "openafs-admin-init" ''
-               for admin in ${lib.escapeShellArgs cfg.privilegedAdministrators}
-               do
-                 ${openafsBin}/bin/bos adduser ${bosAddr} "$admin" -localauth
-               done
-             '');
-          ExecStop = "${openafsBin}/bin/bos shutdown ${bosAddr} -wait -localauth";
-        };
+            bosAddr =
+              if (cfg.advertisedAddresses != [ ]) then builtins.head cfg.advertisedAddresses else "localhost";
+          in
+          {
+            ExecStart = "${openafsBin}/bin/bosserver -nofork";
+            ExecStartPost = mkIf (cfg.privilegedAdministrators != null) (
+              pkgs.writeShellScript "openafs-admin-init" ''
+                for admin in ${lib.escapeShellArgs cfg.privilegedAdministrators}
+                do
+                  ${openafsBin}/bin/bos adduser ${bosAddr} "$admin" -localauth
+                done
+              ''
+            );
+            ExecStop = "${openafsBin}/bin/bos shutdown ${bosAddr} -wait -localauth";
+          };
       };
     };
   };
