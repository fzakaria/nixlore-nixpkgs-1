From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/15] postgresql: refactor to move locale-binary-path.patch into patches/
Date: Sun, 03 Mar 2024 11:38:10 +0000
Message-ID: <292993.patch.01463448be78@nixpkgs.nixlore.dev>
In-Reply-To: <292993@nixpkgs.nixlore.dev>
References: <292993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292993/commits/01463448be78f01a89247071aa8062388e5fde3f
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems to have been put in the wrong place.
---
 pkgs/servers/sql/postgresql/default.nix             |  2 +-
 .../servers/sql/postgresql/locale-binary-path.patch | 13 -------------
 .../sql/postgresql/patches/locale-binary-path.patch | 13 +++++++++++++
 3 files changed, 14 insertions(+), 14 deletions(-)
 delete mode 100644 pkgs/servers/sql/postgresql/locale-binary-path.patch
 create mode 100644 pkgs/servers/sql/postgresql/patches/locale-binary-path.patch

diff --git a/pkgs/servers/sql/postgresql/default.nix b/pkgs/servers/sql/postgresql/default.nix
index 700f0ad99bd1..cfb9553a6d03 100644
--- a/pkgs/servers/sql/postgresql/default.nix
+++ b/pkgs/servers/sql/postgresql/default.nix
@@ -116,7 +116,7 @@ let
       ./patches/findstring.patch
 
       (substituteAll {
-        src = ./locale-binary-path.patch;
+        src = ./patches/locale-binary-path.patch;
         locale = "${if stdenv.isDarwin then darwin.adv_cmds else lib.getBin stdenv.cc.libc}/bin/locale";
       })
 
diff --git a/pkgs/servers/sql/postgresql/locale-binary-path.patch b/pkgs/servers/sql/postgresql/locale-binary-path.patch
deleted file mode 100644
index 08e90bce750c..000000000000
--- a/pkgs/servers/sql/postgresql/locale-binary-path.patch
+++ /dev/null
@@ -1,13 +0,0 @@
-diff --git a/src/backend/commands/collationcmds.c b/src/backend/commands/collationcmds.c
-index fcfc02d..d011394 100644
---- a/src/backend/commands/collationcmds.c
-+++ b/src/backend/commands/collationcmds.c
-@@ -611,7 +611,7 @@ pg_import_system_collations(PG_FUNCTION_ARGS)
- 		aliases = (CollAliasData *) palloc(maxaliases * sizeof(CollAliasData));
- 		naliases = 0;
- 
--		locale_a_handle = OpenPipeStream("locale -a", "r");
-+		locale_a_handle = OpenPipeStream("@locale@ -a", "r");
- 		if (locale_a_handle == NULL)
- 			ereport(ERROR,
- 					(errcode_for_file_access(),
diff --git a/pkgs/servers/sql/postgresql/patches/locale-binary-path.patch b/pkgs/servers/sql/postgresql/patches/locale-binary-path.patch
new file mode 100644
index 000000000000..08e90bce750c
--- /dev/null
+++ b/pkgs/servers/sql/postgresql/patches/locale-binary-path.patch
@@ -0,0 +1,13 @@
+diff --git a/src/backend/commands/collationcmds.c b/src/backend/commands/collationcmds.c
+index fcfc02d..d011394 100644
+--- a/src/backend/commands/collationcmds.c
++++ b/src/backend/commands/collationcmds.c
+@@ -611,7 +611,7 @@ pg_import_system_collations(PG_FUNCTION_ARGS)
+ 		aliases = (CollAliasData *) palloc(maxaliases * sizeof(CollAliasData));
+ 		naliases = 0;
+ 
+-		locale_a_handle = OpenPipeStream("locale -a", "r");
++		locale_a_handle = OpenPipeStream("@locale@ -a", "r");
+ 		if (locale_a_handle == NULL)
+ 			ereport(ERROR,
+ 					(errcode_for_file_access(),
