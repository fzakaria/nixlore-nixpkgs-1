From: "Kai" <k.clasen@fastmail.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/doc: include extensions in postgresql upgrade script
Date: Mon, 24 Mar 2025 19:20:11 +0000
Message-ID: <392831.patch.4867d68ec9e8@nixpkgs.nixlore.dev>
In-Reply-To: <392831@nixpkgs.nixlore.dev>
References: <392831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392831/commits/4867d68ec9e887c81ec4440fa62df5ee0a81a9d0
X-GitHub-Login: kai-tub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/databases/postgresql.md | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/services/databases/postgresql.md b/nixos/modules/services/databases/postgresql.md
index f92e0fd19d02..af1c6ac13b82 100644
--- a/nixos/modules/services/databases/postgresql.md
+++ b/nixos/modules/services/databases/postgresql.md
@@ -207,15 +207,15 @@ For an upgrade, a script like this can be used to simplify the process:
       export NEWBIN="${newPostgres}/bin"
 
       export OLDDATA="${cfg.dataDir}"
-      export OLDBIN="${cfg.package}/bin"
+      export OLDBIN="${cfg.finalPackage}/bin"
 
       install -d -m 0700 -o postgres -g postgres "$NEWDATA"
       cd "$NEWDATA"
-      sudo -u postgres $NEWBIN/initdb -D "$NEWDATA" ${lib.escapeShellArgs cfg.initdbArgs}
+      sudo -u postgres "$NEWBIN/initdb" -D "$NEWDATA" ${lib.escapeShellArgs cfg.initdbArgs}
 
-      sudo -u postgres $NEWBIN/pg_upgrade \
+      sudo -u postgres "$NEWBIN/pg_upgrade" \
         --old-datadir "$OLDDATA" --new-datadir "$NEWDATA" \
-        --old-bindir $OLDBIN --new-bindir $NEWBIN \
+        --old-bindir "$OLDBIN" --new-bindir "$NEWBIN" \
         "$@"
     '')
   ];
