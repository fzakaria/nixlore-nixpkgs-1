From: "Tom Vincent" <github@tlvince.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/btrbk: add --restrict-path option
Date: Fri, 06 Jun 2025 14:01:28 +0000
Message-ID: <414526.patch.63eb3ee17a6e@nixpkgs.nixlore.dev>
In-Reply-To: <414526@nixpkgs.nixlore.dev>
References: <414526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414526/commits/63eb3ee17a6ea2618cf43becb3236cdf4e0b1a72
X-GitHub-Login: tlvince
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/backup/btrbk.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/backup/btrbk.nix b/nixos/modules/services/backup/btrbk.nix
index 9e39bb8ed4bb..f3331017f642 100644
--- a/nixos/modules/services/backup/btrbk.nix
+++ b/nixos/modules/services/backup/btrbk.nix
@@ -276,6 +276,12 @@ in
                 ];
                 description = "What actions can be performed with this SSH key. See ssh_filter_btrbk(1) for details";
               };
+              restrictPath = mkOption {
+                type = types.nullOr types.str;
+                default = null;
+                example = "/path/prefix/to/target";
+                description = "Restrict commands to <path>. See --restrict-path in ssh_filter_btrbk(1).";
+              };
             };
           });
         default = [ ];
@@ -333,10 +339,11 @@ in
             }
             .${cfg.ioSchedulingClass};
           sudo_doas_flag = "--${sudo_doas}";
+          restrictPathOption = optionalString (v.restrictPath != null) "--restrict-path ${v.restrictPath}";
         in
         ''command="${pkgs.util-linux}/bin/ionice -t -c ${toString ioniceClass} ${
           optionalString (cfg.niceness >= 1) "${pkgs.coreutils}/bin/nice -n ${toString cfg.niceness}"
-        } ${pkgs.btrbk}/share/btrbk/scripts/ssh_filter_btrbk.sh ${sudo_doas_flag} ${options}" ${v.key}''
+        } ${pkgs.btrbk}/share/btrbk/scripts/ssh_filter_btrbk.sh ${sudo_doas_flag} ${options} ${restrictPathOption}" ${v.key}''
       ) cfg.sshAccess;
     };
     users.groups.btrbk = { };
