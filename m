From: "George Macon" <george@themacons.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tarsnap: add optional tarsnapper integration
Date: Tue, 23 Apr 2024 01:50:08 +0000
Message-ID: <306153.patch.94bfef37b805@nixpkgs.nixlore.dev>
In-Reply-To: <306153@nixpkgs.nixlore.dev>
References: <306153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306153/commits/94bfef37b8053cb28fa2c066d51d27cd453dec17
X-GitHub-Login: gmacon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/backup/tarsnap.nix | 31 +++++++++++++++++++++++
 1 file changed, 31 insertions(+)

diff --git a/nixos/modules/services/backup/tarsnap.nix b/nixos/modules/services/backup/tarsnap.nix
index b8f848451d40..1eb20faf32ac 100644
--- a/nixos/modules/services/backup/tarsnap.nix
+++ b/nixos/modules/services/backup/tarsnap.nix
@@ -256,6 +256,28 @@ in
                   Whether to follow all symlinks in archive trees.
                 '';
               };
+              tarsnapper = mkOption
+                {
+                  type = types.submodule {
+                    options = {
+                      enable = mkEnableOption "enable tarsnapper integration";
+                      package = mkPackageOption pkgs "tarsnapper" { };
+                      deltas = mkOption {
+                        type = types.str;
+                        default = "6h 7d 31d";
+                        description = ''
+                          The duration of each generation of backups to keep.
+                          See [How expiring backups works](https://github.com/miracle2k/tarsnapper?tab=readme-ov-file#how-expiring-backups-works)
+                          for details on this value.
+                        '';
+                      };
+                    };
+                  };
+
+                  description = ''
+                    Control the tarsnapper cleanup integration.
+                  '';
+                };
             };
           }
         ));
@@ -319,6 +341,15 @@ in
           while ! ping -4 -q -c 1 v1-0-0-server.tarsnap.com &> /dev/null; do sleep 3; done
         '';
 
+        postStart = lib.optionalString cfg.tarsnapper.enable ''
+          ${lib.getExe cfg.tarsnapper.package} \
+            -o configfile /etc/tarsnap/${name}.conf \
+            --target '${name}-$date' \
+            --dateformat '%Y%m%d%H%M%S' \
+            --deltas ${cfg.tarsnapper.deltas} - \
+            expire
+        '';
+
         script = let
           tarsnap = ''${lib.getExe gcfg.package} --configfile "/etc/tarsnap/${name}.conf"'';
           run = ''${tarsnap} -c -f "${name}-$(date +"%Y%m%d%H%M%S")" \
