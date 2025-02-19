From: "Ivan Trubach" <mr.trubach@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] postgresqlTestHook: default to PGSSLMODE=disable
Date: Wed, 19 Feb 2025 13:19:07 +0000
Message-ID: <383377.patch.a42d76501085@nixpkgs.nixlore.dev>
In-Reply-To: <383377@nixpkgs.nixlore.dev>
References: <383377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383377/commits/a42d7650108506fd4e5ad428bbce3fb7657e8da2
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/postgresqlTestHook/postgresql-test-hook.sh | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/po/postgresqlTestHook/postgresql-test-hook.sh b/pkgs/by-name/po/postgresqlTestHook/postgresql-test-hook.sh
index 370286c8fb30..ef9c9fe00736 100644
--- a/pkgs/by-name/po/postgresqlTestHook/postgresql-test-hook.sh
+++ b/pkgs/by-name/po/postgresqlTestHook/postgresql-test-hook.sh
@@ -12,6 +12,8 @@ postgresqlStart() {
   # Server variables:
   #  - only PGDATA: https://www.postgresql.org/docs/current/creating-cluster.html
 
+  export PGSSLMODE=${PGSSLMODE:-disable}
+
   if [[ "${PGDATA:-}" == "" ]]; then
     PGDATA="$NIX_BUILD_TOP/postgresql"
   fi
