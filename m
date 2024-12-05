From: "Pratham Patel" <prathampatel@thefossguy.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/zfs: skip scrub if one is in progress
Date: Thu, 05 Dec 2024 17:04:10 +0000
Message-ID: <362131.patch.56096157238d@nixpkgs.nixlore.dev>
In-Reply-To: <362131@nixpkgs.nixlore.dev>
References: <362131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362131/commits/56096157238d172a387c77e0687a9a940b7661ed
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `zpool-scrub` command has only one non-zero return code and that is
for everything: failed to initiate a scrub for _some_ reason, but not
for which reason. Since that doesn't exist, we can check the output of
the `zpool-status` command and see if a scrub is in progress. If it is,
we skip scrubbing the zpool because doing so would do nothing but cause
the `zpool-scrub` command to erroneously exit.

A `for` loop was added to iterate over multiple zpools, in case there
are more than one zpool that the user hasn't specified in the NixOS
configuration.

Fixes #361952.
---
 nixos/modules/tasks/filesystems/zfs.nix | 21 ++++++++++++++++-----
 1 file changed, 16 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/tasks/filesystems/zfs.nix b/nixos/modules/tasks/filesystems/zfs.nix
index 87876867c572..747916ff853b 100644
--- a/nixos/modules/tasks/filesystems/zfs.nix
+++ b/nixos/modules/tasks/filesystems/zfs.nix
@@ -887,13 +887,24 @@ in
           Type = "simple";
         };
         script = ''
-          # shellcheck disable=SC2046
-          ${cfgZfs.package}/bin/zpool scrub -w ${
+          PATH="$PATH:${cfgZfs.package}/bin"
+          export PATH
+
+          zpoolsToScrub=${
             if cfgScrub.pools != [] then
-              (lib.concatStringsSep " " cfgScrub.pools)
+              "( " + (lib.strings.concatStringsSep " " cfgScrub.pools) + " )"
             else
-              "$(${cfgZfs.package}/bin/zpool list -H -o name)"
-            }
+              "( $(zpool list -H -o name) )"
+          }
+
+          for zpoolToScrub in "''${zpoolsToScrub[@]}"; do
+              if zpool status "''${zpoolToScrub}" | grep -q 'scrub in progress'; then
+                  echo "The zpool ''${zpoolToScrub} is already being scrubbed at the moment."
+                  continue
+              else
+                  zpool scrub -w "''${zpoolToScrub}"
+              fi
+          done
         '';
       };
 
