From: "Nessdoor" <entropy.overseer@entropic.network>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] nixos.openafsServer: do not hardcode "localhost" for bos commands
Date: Fri, 23 Aug 2024 14:32:07 +0000
Message-ID: <336793.patch.c8eb77a88dcc@nixpkgs.nixlore.dev>
In-Reply-To: <336793@nixpkgs.nixlore.dev>
References: <336793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336793/commits/c8eb77a88dcc028459428888b0c2799570071923
X-GitHub-Login: nessdoor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/network-filesystems/openafs/server.nix   | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/network-filesystems/openafs/server.nix b/nixos/modules/services/network-filesystems/openafs/server.nix
index f1f475b16462..1cfe84e910d8 100644
--- a/nixos/modules/services/network-filesystems/openafs/server.nix
+++ b/nixos/modules/services/network-filesystems/openafs/server.nix
@@ -361,16 +361,21 @@ in
         '' + lib.optionalString (cfg.privilegedAdministrators != null) ''
           rm -f /etc/openafs/server/UserList
         '';
-        serviceConfig = {
+        serviceConfig =
+          let
+            bosAddr = if (cfg.advertisedAddresses != [ ])
+                      then builtins.head cfg.advertisedAddresses
+                      else "localhost";
+          in {
           ExecStart = "${openafsBin}/bin/bosserver -nofork";
           ExecStartPost = mkIf (cfg.privilegedAdministrators != null)
             (pkgs.writeShellScript "openafs-admin-init" ''
                for admin in ${lib.escapeShellArgs cfg.privilegedAdministrators}
                do
-                 ${openafsBin}/bin/bos adduser localhost "$admin" -localauth
+                 ${openafsBin}/bin/bos adduser ${bosAddr} "$admin" -localauth
                done
              '');
-          ExecStop = "${openafsBin}/bin/bos shutdown localhost -wait -localauth";
+          ExecStop = "${openafsBin}/bin/bos shutdown ${bosAddr} -wait -localauth";
         };
       };
     };
