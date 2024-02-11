From: "Josh Hoffer" <jhoffer@sansorgan.es>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/mysql: remove MySQL fixed 30 second timeout
Date: Sun, 11 Feb 2024 23:47:21 +0000
Message-ID: <288166.patch.e553e37abfb7@nixpkgs.nixlore.dev>
In-Reply-To: <288166@nixpkgs.nixlore.dev>
References: <288166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288166/commits/e553e37abfb7e7fbd280c0b02d43ecd4331fe3c5
X-GitHub-Login: Princemachiavelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Removed hard coded timeout in postScript, allow using
more general systemd TimeoutStartSec instead.
---
 nixos/modules/services/databases/mysql.nix | 8 --------
 1 file changed, 8 deletions(-)

diff --git a/nixos/modules/services/databases/mysql.nix b/nixos/modules/services/databases/mysql.nix
index 128bb0862175..788a4bd43c68 100644
--- a/nixos/modules/services/databases/mysql.nix
+++ b/nixos/modules/services/databases/mysql.nix
@@ -379,17 +379,9 @@ in
       in ''
         ${optionalString (!isMariaDB) ''
           # Wait until the MySQL server is available for use
-          count=0
           while [ ! -e /run/mysqld/mysqld.sock ]
           do
-              if [ $count -eq 30 ]
-              then
-                  echo "Tried 30 times, giving up..."
-                  exit 1
-              fi
-
               echo "MySQL daemon not yet started. Waiting for 1 second..."
-              count=$((count++))
               sleep 1
           done
         ''}
