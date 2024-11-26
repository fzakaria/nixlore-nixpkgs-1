From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] postgresqlPackages.pg-gvm: move from top-level package
Date: Tue, 26 Nov 2024 21:18:52 +0000
Message-ID: <359421.patch.511b0843c746@nixpkgs.nixlore.dev>
In-Reply-To: <359421@nixpkgs.nixlore.dev>
References: <359421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359421/commits/511b0843c746d6aea287e16d6e2c6bd35e592998
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a PostgreSQL extension, which only works properly when made
available in the postgresql.pkgs package set.
---
 pkgs/by-name/pg/pg-gvm/package.nix          | 61 ---------------------
 pkgs/servers/sql/postgresql/ext/default.nix |  2 +
 pkgs/servers/sql/postgresql/ext/pg-gvm.nix  | 51 +++++++++++++++++
 pkgs/top-level/aliases.nix                  |  1 +
 4 files changed, 54 insertions(+), 61 deletions(-)
 delete mode 100644 pkgs/by-name/pg/pg-gvm/package.nix
 create mode 100644 pkgs/servers/sql/postgresql/ext/pg-gvm.nix

diff --git a/pkgs/by-name/pg/pg-gvm/package.nix b/pkgs/by-name/pg/pg-gvm/package.nix
deleted file mode 100644
index dca83ea0bdd6..000000000000
--- a/pkgs/by-name/pg/pg-gvm/package.nix
+++ /dev/null
@@ -1,61 +0,0 @@
-{
-  cmake,
-  fetchFromGitHub,
-  glib,
-  gvm-libs,
-  icu,
-  lib,
-  libical,
-  pcre2,
-  pkg-config,
-  postgresql,
-  stdenv,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "pg-gvm";
-  version = "22.6.5";
-
-  src = fetchFromGitHub {
-    owner = "greenbone";
-    repo = "pg-gvm";
-    rev = "refs/tags/v${version}";
-    hash = "sha256-19ZmQdLjfwJwOMoO16rKJYKOnRyt7SQOdkYTxt8WQ2A=";
-  };
-
-  strictDeps = true;
-
-  configurePhase = ''
-    runHook preConfigure
-
-    cmake \
-      -DCMAKE_INSTALL_DEV_PREFIX=$out .
-
-    runHook postConfigure
-  '';
-
-  nativeBuildInputs = [
-    cmake
-    pkg-config
-    postgresql
-  ];
-
-  buildInputs = [
-    glib
-    gvm-libs
-    icu
-    libical
-    pcre2
-    postgresql
-  ];
-
-  meta = {
-    description = "Greenbone Library for helper functions in PostgreSQL";
-    homepage = "https://github.com/greenbone/pg-gvm";
-    changelog = "https://github.com/greenbone/pg-gvm/releases/tag/v${version}";
-    license = lib.licenses.gpl3Only;
-    maintainers = with lib.maintainers; [ tochiaha ];
-    mainProgram = "pg-gvm";
-    platforms = lib.platforms.all;
-  };
-}
diff --git a/pkgs/servers/sql/postgresql/ext/default.nix b/pkgs/servers/sql/postgresql/ext/default.nix
index 30cd54914119..4df9052ebb9a 100644
--- a/pkgs/servers/sql/postgresql/ext/default.nix
+++ b/pkgs/servers/sql/postgresql/ext/default.nix
@@ -72,6 +72,8 @@ in {
 
     pg_net = super.callPackage ./pg_net.nix { };
 
+    pg-gvm = super.callPackage ./pg-gvm.nix { };
+
     pg-semver = super.callPackage ./pg-semver.nix { };
 
     pgtap = super.callPackage ./pgtap.nix { };
diff --git a/pkgs/servers/sql/postgresql/ext/pg-gvm.nix b/pkgs/servers/sql/postgresql/ext/pg-gvm.nix
new file mode 100644
index 000000000000..249300584112
--- /dev/null
+++ b/pkgs/servers/sql/postgresql/ext/pg-gvm.nix
@@ -0,0 +1,51 @@
+{
+  buildPostgresqlExtension,
+  cmake,
+  fetchFromGitHub,
+  glib,
+  gvm-libs,
+  icu,
+  lib,
+  libical,
+  pcre2,
+  pkg-config,
+  postgresql,
+}:
+
+buildPostgresqlExtension (finalAttrs: {
+  pname = "pg-gvm";
+  version = "22.6.5";
+
+  src = fetchFromGitHub {
+    owner = "greenbone";
+    repo = "pg-gvm";
+    rev = "refs/tags/v${finalAttrs.version}";
+    hash = "sha256-19ZmQdLjfwJwOMoO16rKJYKOnRyt7SQOdkYTxt8WQ2A=";
+  };
+
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+    postgresql
+  ];
+
+  buildInputs = [
+    glib
+    gvm-libs
+    icu
+    libical
+    pcre2
+  ];
+
+  meta = {
+    description = "Greenbone Library for helper functions in PostgreSQL";
+    homepage = "https://github.com/greenbone/pg-gvm";
+    changelog = "https://github.com/greenbone/pg-gvm/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ tochiaha ];
+    mainProgram = "pg-gvm";
+    platforms = postgresql.meta.platforms;
+  };
+})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 56a4fcbcd822..650056e66615 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -972,6 +972,7 @@ mapAliases {
   perldevel = throw "'perldevel' has been dropped due to lack of updates in nixpkgs and lack of consistent support for devel versions by 'perl-cross' releases, use 'perl' instead";
   perldevelPackages = perldevel;
   petrinizer = throw "'petrinizer' has been removed, as it was broken and unmaintained"; # added 2024-05-09
+  pg-gvm = throw "pg-gvm has been moved to postgresql.pkgs.pg-gvm to make it work with all versions of PostgreSQL"; # added 2024-11-30
   pgadmin = pgadmin4;
   pharo-spur64 = pharo; # Added 2022-08-03
   picom-next = picom; # Added 2024-02-13
