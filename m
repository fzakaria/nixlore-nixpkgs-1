From: "bstanderline" <153822813+bstanderline@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/osquery: revert test for database_path
Date: Wed, 05 Mar 2025 17:02:32 +0000
Message-ID: <387336.patch.e9ef8fd7c2db@nixpkgs.nixlore.dev>
In-Reply-To: <387336@nixpkgs.nixlore.dev>
References: <387336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387336/commits/e9ef8fd7c2db8984bf82e59a1ae87f3e37612d28
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit e0ac5194ab67c0b7230957d67ecdd6b3e64fadf6)
---
 nixos/tests/osquery.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/tests/osquery.nix b/nixos/tests/osquery.nix
index 0943284d7854..5faf2f343740 100644
--- a/nixos/tests/osquery.nix
+++ b/nixos/tests/osquery.nix
@@ -53,7 +53,7 @@ import ./make-test-python.nix (
         machine.succeed("echo 'SELECT value FROM osquery_flags WHERE name = \"nullvalue\";' | osqueryi | tee /dev/console | grep -q ${nullvalue}")
 
         # Module creates directories for default database_path and pidfile flag values.
-        machine.succeed("test -d $(dirname /var/lib/${cfg.flags.database_path})")
+        machine.succeed("test -d $(dirname ${cfg.flags.database_path})")
         machine.succeed("test -d $(dirname ${cfg.flags.pidfile})")
       '';
   }
