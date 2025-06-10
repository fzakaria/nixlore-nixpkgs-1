From: "Markus Kowalewski" <markus.kowalewski@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/slurm: remove mysql/InnoDB tuning settings, unbreak test
Date: Tue, 10 Jun 2025 08:34:11 +0000
Message-ID: <415523.patch.68d450a5b810@nixpkgs.nixlore.dev>
In-Reply-To: <415523@nixpkgs.nixlore.dev>
References: <415523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415523/commits/68d450a5b8102f104db6e9f2ea133730398256d5
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The tuning settings are recommended for production setups:
(https://slurm.schedmd.com/accounting.html#slurm-accounting-configuration-before-build)

These are not needed in the test and broke the MySQL service.
---
 nixos/tests/slurm.nix | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/nixos/tests/slurm.nix b/nixos/tests/slurm.nix
index cac0a671ca8b..1747e714117a 100644
--- a/nixos/tests/slurm.nix
+++ b/nixos/tests/slurm.nix
@@ -118,12 +118,6 @@ in
                 name = "slurm";
               }
             ];
-            settings.mysqld = {
-              # recommendations from: https://slurm.schedmd.com/accounting.html#mysql-configuration
-              innodb_buffer_pool_size = "1024M";
-              innodb_log_file_size = "64M";
-              innodb_lock_wait_timeout = 900;
-            };
           };
         };
 
