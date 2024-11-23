From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] postgresqlPackages.{pgvecto-rs,timescaledb_toolkit}: fix build on darwin
Date: Sat, 23 Nov 2024 18:22:34 +0000
Message-ID: <358531.patch.3d17791cec4a@nixpkgs.nixlore.dev>
In-Reply-To: <358531@nixpkgs.nixlore.dev>
References: <358531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358531/commits/3d17791cec4ad578fc9dc03b68b0a45e5291334f
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cargo-pgrx runs a temporary PostgreSQL cluster when building. This needs
to run with unix sockets only, otherwise it breaks in the darwin
sandbox.

(cherry picked from commit 62b175ed21902437539a1903d95cd299a4af1c51)
---
 .../tools/rust/cargo-pgrx/buildPgrxExtension.nix     | 12 +++++++++---
 .../sql/postgresql/ext/pgvecto-rs/default.nix        |  4 ++--
 2 files changed, 11 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/tools/rust/cargo-pgrx/buildPgrxExtension.nix b/pkgs/development/tools/rust/cargo-pgrx/buildPgrxExtension.nix
index 89293ab62ef8..785a500c3917 100644
--- a/pkgs/development/tools/rust/cargo-pgrx/buildPgrxExtension.nix
+++ b/pkgs/development/tools/rust/cargo-pgrx/buildPgrxExtension.nix
@@ -85,15 +85,21 @@ let
 
   pgrxPostgresMajor = lib.versions.major postgresql.version;
   preBuildAndTest = ''
-    export PGRX_HOME=$(mktemp -d)
+    export PGRX_HOME="$(mktemp -d)"
     export PGDATA="$PGRX_HOME/data-${pgrxPostgresMajor}/"
     cargo-pgrx pgrx init "--pg${pgrxPostgresMajor}" ${lib.getDev postgresql}/bin/pg_config
-    echo "unix_socket_directories = '$(mktemp -d)'" > "$PGDATA/postgresql.conf"
+
+    # unix sockets work in sandbox, too.
+    export PGHOST="$(mktemp -d)"
+    cat > "$PGDATA/postgresql.conf" <<EOF
+    listen_addresses = ''\''
+    unix_socket_directories = '$PGHOST'
+    EOF
 
     # This is primarily for Mac or other Nix systems that don't use the nixbld user.
     export USER="$(whoami)"
     pg_ctl start
-    createuser -h localhost --superuser --createdb "$USER" || true
+    createuser --superuser --createdb "$USER" || true
     pg_ctl stop
   '';
 
diff --git a/pkgs/servers/sql/postgresql/ext/pgvecto-rs/default.nix b/pkgs/servers/sql/postgresql/ext/pgvecto-rs/default.nix
index f25afda0ca61..89a7dfe4b591 100644
--- a/pkgs/servers/sql/postgresql/ext/pgvecto-rs/default.nix
+++ b/pkgs/servers/sql/postgresql/ext/pgvecto-rs/default.nix
@@ -90,8 +90,8 @@ in
   };
 
   meta = with lib; {
-    # Upstream removed support for PostgreSQL 12 and 13 on 0.3.0: https://github.com/tensorchord/pgvecto.rs/issues/343
-    broken = stdenv.hostPlatform.isDarwin || (versionOlder postgresql.version "14") ||
+    # Upstream removed support for PostgreSQL 13 on 0.3.0: https://github.com/tensorchord/pgvecto.rs/issues/343
+    broken = (versionOlder postgresql.version "14") ||
       # PostgreSQL 17 support issue upstream: https://github.com/tensorchord/pgvecto.rs/issues/607
       # Check after next package update.
       versionAtLeast postgresql.version "17" && version == "0.3.0";
