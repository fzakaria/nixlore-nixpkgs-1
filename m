From: "Shawn8901" <shawn8901@googlemail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kdePackages.akonadi: enable support for SQLite and PostgreSQL backends
Date: Mon, 24 Feb 2025 16:27:41 +0000
Message-ID: <384804.patch.c5a810062fc4@nixpkgs.nixlore.dev>
In-Reply-To: <384804@nixpkgs.nixlore.dev>
References: <384804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384804/commits/c5a810062fc4e2df3c0e87d954f064287d74c98c
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/kde/gear/akonadi/default.nix | 52 +++++++++++++++++++++++--------
 1 file changed, 39 insertions(+), 13 deletions(-)

diff --git a/pkgs/kde/gear/akonadi/default.nix b/pkgs/kde/gear/akonadi/default.nix
index bb6d2f609930..ea99a1cd697f 100644
--- a/pkgs/kde/gear/akonadi/default.nix
+++ b/pkgs/kde/gear/akonadi/default.nix
@@ -7,7 +7,17 @@
   shared-mime-info,
   xz,
   mariadb,
+  postgresql,
+  sqlite,
+  backend ? "mysql",
 }:
+
+assert lib.assertOneOf "backend" backend [
+  "mysql"
+  "postgres"
+  "sqlite"
+];
+
 mkKdeDerivation {
   pname = "akonadi";
 
@@ -16,24 +26,40 @@ mkKdeDerivation {
     ./ignore-mysql-config-timestamp.patch
   ];
 
-  extraCmakeFlags = [
-    "-DMYSQLD_SCRIPTS_PATH=${lib.getBin mariadb}/bin"
-  ];
+  extraCmakeFlags =
+    [ "-DDATABASE_BACKEND=${lib.toUpper backend}" ]
+    ++ lib.optionals (backend == "mysql") [
+      "-DMYSQLD_SCRIPTS_PATH=${lib.getBin mariadb}/bin"
+    ]
+    ++ lib.optionals (backend == "postgres") [
+      "-DPOSTGRES_PATH=${lib.getBin postgresql}/bin"
+    ];
 
   extraNativeBuildInputs = [
     qttools
     shared-mime-info
   ];
-  extraBuildInputs = [
-    kaccounts-integration
-    accounts-qt
-    xz
-    mariadb
-  ];
+
+  extraBuildInputs =
+    [
+      kaccounts-integration
+      accounts-qt
+      xz
+    ]
+    ++ lib.optionals (backend == "mysql") [ mariadb ]
+    ++ lib.optionals (backend == "postgres") [ postgresql ]
+    ++ lib.optionals (backend == "sqlite") [ sqlite ];
 
   # Hardcoded as a QString, which is UTF-16 so Nix can't pick it up automatically
-  postFixup = ''
-    mkdir -p $out/nix-support
-    echo "${mariadb}" > $out/nix-support/depends
-  '';
+
+  postFixup =
+    ''
+      mkdir -p $out/nix-support
+    ''
+    ++ lib.optional (backend == "mysql") ''
+      echo "${mariadb}" > $out/nix-support/depends
+    ''
+    ++ lib.optional (backend == "postgres") ''
+      echo "${postgresql}" > $out/nix-support/depends
+    '';
 }
