From: "Sebastian Sellmeier" <mail@sebastian-sellmeier.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/restic: add option maxCpuCores to limit cpu-usage per backup-job
Date: Sat, 25 May 2024 19:57:16 +0000
Message-ID: <314668.patch.2846b40e51df@nixpkgs.nixlore.dev>
In-Reply-To: <314668@nixpkgs.nixlore.dev>
References: <314668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314668/commits/2846b40e51dfd0e42515dcadaca33746283eb279
X-GitHub-Login: SebTM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/backup/restic.nix | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/nixos/modules/services/backup/restic.nix b/nixos/modules/services/backup/restic.nix
index 69df4f60d8de..4c8787953712 100644
--- a/nixos/modules/services/backup/restic.nix
+++ b/nixos/modules/services/backup/restic.nix
@@ -302,6 +302,16 @@ in
               '';
               example = 0.1;
             };
+
+            maxCpuCores = lib.mkOption {
+              type = with lib.types; nullOr ints.positive;
+              description = ''
+                By default, restic uses all available CPU cores. This options uses the environment variable GOMAXPROCS to
+                limit the number of used CPU cores. For example to use a single CPU core, use GOMAXPROCS=1. Limiting
+                the number of usable CPU cores, can slightly reduce the memory usage of restic.
+              '';
+              default = null;
+            };
           };
         }
       )
@@ -390,6 +400,9 @@ in
             )
             // lib.optionalAttrs (backup.progressFps != null) {
               RESTIC_PROGRESS_FPS = toString backup.progressFps;
+            }
+            // lib.optionalAttrs (backup.maxCpuCores != null) {
+              GOMAXPROCS = builtins.toString backup.maxCpuCores;
             };
           path = [ config.programs.ssh.package ];
           restartIfChanged = false;
