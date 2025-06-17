From: "Wanja Zaeske" <wanja.zaeske@dlr.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] doc/postgresql: avoid errors with locale
Date: Tue, 17 Jun 2025 08:31:20 +0000
Message-ID: <417474.patch.08d754feaeab@nixpkgs.nixlore.dev>
In-Reply-To: <417474@nixpkgs.nixlore.dev>
References: <417474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417474/commits/08d754feaeab2a1cdb65d1e4a5ba8c677f3d28ec
X-GitHub-Login: wucke13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For us the PostgreSQL `upgrade-pg-cluster` script failed due to a local
the local set in the environment. The failure looks like this:

```console
+ systemctl stop postgresql
+ export NEWDATA=/var/lib/postgresql/14
+ NEWDATA=/var/lib/postgresql/14
+ export NEWBIN=/nix/store/XXX-postgresql-and-plugins-14.18/bin
+ NEWBIN=/nix/store/XXX-postgresql-and-plugins-14.18/bin
+ export OLDDATA=/var/lib/postgresql/13
+ OLDDATA=/var/lib/postgresql/13
+ export OLDBIN=/nix/store/6ybib0dckg2pqjkk0p52k3y9394rmlhr-postgresql-and-plugins-13.21/bin
+ OLDBIN=/nix/store/6ybib0dckg2pqjkk0p52k3y9394rmlhr-postgresql-and-plugins-13.21/bin
+ install -d -m 0700 -o postgres -g postgres /var/lib/postgresql/14
+ cd /var/lib/postgresql/14
+ sudo -u postgres /nix/store/XXX-postgresql-and-plugins-14.18/bin/initdb -D /var/lib/postgresql/14
The files belonging to this database system will be owned by user "postgres".
This user must also own the server process.
initdb: error: invalid locale settings; check LANG and LC_* environment variables
```

To avoid this, we recommend `unset`ing all locale variables, as
implemented in this commit.
---
 nixos/modules/services/databases/postgresql.md | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/services/databases/postgresql.md b/nixos/modules/services/databases/postgresql.md
index e1256c9672f2..117ea2377477 100644
--- a/nixos/modules/services/databases/postgresql.md
+++ b/nixos/modules/services/databases/postgresql.md
@@ -240,6 +240,8 @@ For an upgrade, a script like this can be used to simplify the process:
       export OLDDATA="${cfg.dataDir}"
       export OLDBIN="${cfg.finalPackage}/bin"
 
+      unset LANG LC_CTYPE LC_COLLATE LC_MESSAGES LC_MONETARY LC_NUMERIC LC_TIME LC_ADDRESS LC_IDENTIFICATION LC_MEASUREMENT LC_NAME LC_PAPER LC_TELEPHONE
+
       install -d -m 0700 -o postgres -g postgres "$NEWDATA"
       cd "$NEWDATA"
       sudo -u postgres "$NEWBIN/initdb" -D "$NEWDATA" ${lib.escapeShellArgs cfg.initdbArgs}
