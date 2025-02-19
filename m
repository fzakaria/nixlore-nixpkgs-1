From: "Ivan Trubach" <mr.trubach@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] postgresqlTestHook: speed up with --no-sync and --mode=immediate flags
Date: Wed, 19 Feb 2025 13:19:06 +0000
Message-ID: <383377.patch.5cc7dd6f60fb@nixpkgs.nixlore.dev>
In-Reply-To: <383377@nixpkgs.nixlore.dev>
References: <383377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383377/commits/5cc7dd6f60fbf0c1dd9d5f0121d725cbe15ef860
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/postgresqlTestHook/postgresql-test-hook.sh | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/po/postgresqlTestHook/postgresql-test-hook.sh b/pkgs/by-name/po/postgresqlTestHook/postgresql-test-hook.sh
index d09153b2d644..370286c8fb30 100644
--- a/pkgs/by-name/po/postgresqlTestHook/postgresql-test-hook.sh
+++ b/pkgs/by-name/po/postgresqlTestHook/postgresql-test-hook.sh
@@ -54,7 +54,7 @@ EOF
     false
   fi
   echo 'initializing postgresql'
-  initdb -U postgres
+  initdb --username=postgres --auth=trust --no-sync --no-instructions
 
   echo "$postgresqlExtraSettings" >>"$PGDATA/postgresql.conf"
 
@@ -79,5 +79,5 @@ EOF
 
 postgresqlStop() {
   echo 'stopping postgresql'
-  pg_ctl stop
+  pg_ctl stop --mode=immediate
 }
