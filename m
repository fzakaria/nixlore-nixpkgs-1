From: "Tomas Antonio Lopez" <entropy.overseer@entropic.network>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] nixos/openafsServer: add privilegedAdministrators setting
Date: Fri, 23 Aug 2024 14:32:05 +0000
Message-ID: <336793.patch.b129d42a12ee@nixpkgs.nixlore.dev>
In-Reply-To: <336793@nixpkgs.nixlore.dev>
References: <336793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336793/commits/b129d42a12ee9b52f01090ce29a265a3a2ab39c2
X-GitHub-Login: nessdoor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Allow users to set the list of privileged administrators declaratively.
---
 .../network-filesystems/openafs/server.nix    | 30 +++++++++++++++++++
 1 file changed, 30 insertions(+)

diff --git a/nixos/modules/services/network-filesystems/openafs/server.nix b/nixos/modules/services/network-filesystems/openafs/server.nix
index c3b71cb2b2ba..f1f475b16462 100644
--- a/nixos/modules/services/network-filesystems/openafs/server.nix
+++ b/nixos/modules/services/network-filesystems/openafs/server.nix
@@ -282,6 +282,27 @@ in
         '';
       };
 
+      privilegedAdministrators = mkOption {
+        default = null;
+        type = types.nullOr (types.listOf types.str);
+        description = ''
+          List of AFS principals that are allowed to carry out privileged
+          administrative operations. If set to null, AFS servers will use the
+          contents of any pre-existing {file}`/etc/openafs/server/UserList`
+          file, instead (see {manpage}`UserList(5)`).
+
+          ::: {.warning}
+          Changing the value of this attribute to anything other than null
+          deletes any pre-existing content from
+          {file}`/etc/openafs/server/UserList` on server startup. Further
+          changes to the list of privileged administrators via the {command}`bos
+          adduser` and {command}`bos removeuser` commands will also be discarded
+          at the next startup.
+          :::
+        '';
+        example = [ "root.admin" ];
+      };
+
     };
 
   };
@@ -337,9 +358,18 @@ in
           mkdir -m 0755 -p /var/openafs
           ${optionalString (netInfo != null) "cp ${netInfo} /var/openafs/netInfo"}
           ${optionalString useBuCellServDB "cp ${buCellServDB}"}
+        '' + lib.optionalString (cfg.privilegedAdministrators != null) ''
+          rm -f /etc/openafs/server/UserList
         '';
         serviceConfig = {
           ExecStart = "${openafsBin}/bin/bosserver -nofork";
+          ExecStartPost = mkIf (cfg.privilegedAdministrators != null)
+            (pkgs.writeShellScript "openafs-admin-init" ''
+               for admin in ${lib.escapeShellArgs cfg.privilegedAdministrators}
+               do
+                 ${openafsBin}/bin/bos adduser localhost "$admin" -localauth
+               done
+             '');
           ExecStop = "${openafsBin}/bin/bos shutdown localhost -wait -localauth";
         };
       };
