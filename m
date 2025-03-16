From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 70/72] postgresqlPackages: rename buildPostgresqlExtension to postgresqlBuildExtension
Date: Sun, 16 Mar 2025 20:39:05 +0000
Message-ID: <390487.patch.72b8186ff7bb@nixpkgs.nixlore.dev>
In-Reply-To: <390487@nixpkgs.nixlore.dev>
References: <390487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390487/commits/72b8186ff7bbb914573d5e52c8326b8a12e44c1f
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is for consistency with postgresqlTestExtension and
postgresqlTestHook. Everything that is passed via postgresql's
generic.nix "packages scope" now is prefixed with "postgresql".
---
 .../postgresql/buildPostgresqlExtension.nix   | 149 ------------------
 pkgs/servers/sql/postgresql/ext/age.nix       |   4 +-
 .../servers/sql/postgresql/ext/anonymizer.nix |   4 +-
 .../postgresql/ext/apache_datasketches.nix    |   4 +-
 pkgs/servers/sql/postgresql/ext/citus.nix     |   4 +-
 .../servers/sql/postgresql/ext/cstore_fdw.nix |   4 +-
 pkgs/servers/sql/postgresql/ext/h3-pg.nix     |   4 +-
 pkgs/servers/sql/postgresql/ext/hypopg.nix    |   4 +-
 .../sql/postgresql/ext/jsonb_deep_sum.nix     |   4 +-
 pkgs/servers/sql/postgresql/ext/lantern.nix   |   4 +-
 pkgs/servers/sql/postgresql/ext/periods.nix   |   4 +-
 pkgs/servers/sql/postgresql/ext/pg-gvm.nix    |   4 +-
 pkgs/servers/sql/postgresql/ext/pg-semver.nix |   4 +-
 .../sql/postgresql/ext/pg_auto_failover.nix   |   4 +-
 pkgs/servers/sql/postgresql/ext/pg_bigm.nix   |   4 +-
 .../sql/postgresql/ext/pg_byteamagic.nix      |   4 +-
 pkgs/servers/sql/postgresql/ext/pg_cron.nix   |   4 +-
 .../servers/sql/postgresql/ext/pg_ed25519.nix |   4 +-
 .../sql/postgresql/ext/pg_hint_plan.nix       |   4 +-
 pkgs/servers/sql/postgresql/ext/pg_hll.nix    |   4 +-
 pkgs/servers/sql/postgresql/ext/pg_ivm.nix    |   4 +-
 .../sql/postgresql/ext/pg_libversion.nix      |   4 +-
 pkgs/servers/sql/postgresql/ext/pg_net.nix    |   4 +-
 .../servers/sql/postgresql/ext/pg_partman.nix |   4 +-
 .../sql/postgresql/ext/pg_rational.nix        |   4 +-
 .../sql/postgresql/ext/pg_relusage.nix        |   4 +-
 pkgs/servers/sql/postgresql/ext/pg_repack.nix |   4 +-
 .../sql/postgresql/ext/pg_roaringbitmap.nix   |   4 +-
 .../sql/postgresql/ext/pg_safeupdate.nix      |   4 +-
 .../sql/postgresql/ext/pg_similarity.nix      |   4 +-
 .../servers/sql/postgresql/ext/pg_squeeze.nix |   4 +-
 pkgs/servers/sql/postgresql/ext/pg_tle.nix    |   4 +-
 pkgs/servers/sql/postgresql/ext/pg_topn.nix   |   4 +-
 pkgs/servers/sql/postgresql/ext/pg_uuidv7.nix |   4 +-
 pkgs/servers/sql/postgresql/ext/pgaudit.nix   |   4 +-
 pkgs/servers/sql/postgresql/ext/pgddl.nix     |   4 +-
 pkgs/servers/sql/postgresql/ext/pgjwt.nix     |   4 +-
 pkgs/servers/sql/postgresql/ext/pgmq.nix      |   4 +-
 pkgs/servers/sql/postgresql/ext/pgroonga.nix  |   4 +-
 pkgs/servers/sql/postgresql/ext/pgrouting.nix |   4 +-
 pkgs/servers/sql/postgresql/ext/pgsodium.nix  |   4 +-
 .../servers/sql/postgresql/ext/pgsql-http.nix |   4 +-
 pkgs/servers/sql/postgresql/ext/pgtap.nix     |   4 +-
 pkgs/servers/sql/postgresql/ext/pgvector.nix  |   4 +-
 .../sql/postgresql/ext/plpgsql_check.nix      |   4 +-
 pkgs/servers/sql/postgresql/ext/plr.nix       |   4 +-
 .../sql/postgresql/ext/plv8/package.nix       |   4 +-
 pkgs/servers/sql/postgresql/ext/postgis.nix   |   4 +-
 pkgs/servers/sql/postgresql/ext/repmgr.nix    |   4 +-
 pkgs/servers/sql/postgresql/ext/rum.nix       |   4 +-
 pkgs/servers/sql/postgresql/ext/smlar.nix     |   4 +-
 .../servers/sql/postgresql/ext/sqlite_fdw.nix |   4 +-
 .../sql/postgresql/ext/system_stats.nix       |   4 +-
 pkgs/servers/sql/postgresql/ext/tds_fdw.nix   |   4 +-
 .../sql/postgresql/ext/temporal_tables.nix    |   4 +-
 .../sql/postgresql/ext/timescaledb.nix        |   4 +-
 pkgs/servers/sql/postgresql/ext/wal2json.nix  |   4 +-
 pkgs/servers/sql/postgresql/generic.nix       |   2 +-
 .../postgresql/postgresqlBuildExtension.nix   | 149 ++++++++++++++++++
 59 files changed, 262 insertions(+), 262 deletions(-)
 delete mode 100644 pkgs/servers/sql/postgresql/buildPostgresqlExtension.nix
 create mode 100644 pkgs/servers/sql/postgresql/postgresqlBuildExtension.nix

diff --git a/pkgs/servers/sql/postgresql/buildPostgresqlExtension.nix b/pkgs/servers/sql/postgresql/buildPostgresqlExtension.nix
deleted file mode 100644
index a427b7f88053..000000000000
--- a/pkgs/servers/sql/postgresql/buildPostgresqlExtension.nix
+++ /dev/null
@@ -1,149 +0,0 @@
-# PostgreSQL's build system for extensions (PGXS) makes the following assumptions:
-# - All extensions will be installed in the same prefix as PostgreSQL itself.
-# - pg_config is able to return the correct paths for bindir/libdir/datadir etc.
-#
-# Both of those assumptions break with nix. Since each extension is a separate
-# derivation, we need to put all its files into a different folder. At the same
-# time, pg_config only points to the PostgreSQL derivation's paths.
-#
-# When building extensions, the paths provided by pg_config are used for two
-# purposes:
-# - To find postgres libs and headers and reference those paths via -L and -I flags.
-# - To determine the correct install directory.
-#
-# The PGXS Makefiles also support an environment variable DESTDIR, which is added as
-# a prefix to all install locations. This is primarily used for temporary installs
-# while running the test suite. Since pg_config returns absolute paths to /nix/store
-# for us, using DESTDIR will result in install locations of the form:
-#   $DESTIDR/nix/store/<postgresql-output>/...
-#
-# In multiple iterations, the following approaches have been tried to work around all
-# of this:
-# 1. For a long time, all extensions in nixpkgs just overwrote the installPhase
-#    and moved the respective files to the correct location manually. This approach
-#    is not maintainable, because whenever upstream adds a new file, we'd have to
-#    make sure the file is correctly installed as well. Additionally, it makes adding
-#    a new extension harder than it should be.
-#
-# 2. A wrapper around pg_config could just replace the returned paths with paths to
-#    $out of currently building derivation, i.e. the extension. This works for install-
-#    ation, but breaks for any of the libs and headers the extension needs from postgres
-#    itself.
-#
-# 3. A variation of 2., but make the pg_config wrapper only return the changed paths
-#    during the installPahse. During configure and build, it would return the regular
-#    paths to the PostgreSQL derivation. This works better, but not for every case.
-#    Some extensions try to be smarter and search for the "postgres" binary to deduce
-#    the necessary paths from that. Those would still need special handling.
-#
-# 4. Use the fact that DESTDIR is prepended to every installation directory - and only
-#    there, to run a replacement of all Makefiles in postgres' lib/pgxs/ folder and
-#    all Makefiles in the extension's source. "$DESTDIR/$bindir" can be replaced with
-#    "$out/bin" etc. - thus mapping the installPhase directly into the right output.
-#    This works beautifully - for the majority of cases. But it doesn't work for
-#    some extensions that use CMake. And it doesn't work for some extensions that use
-#    custom variables instead of the default "bindir" and friends.
-#
-# 5. Just set DESTDIR to the extensions's output and then clean up afterward. This will
-#    result in paths like this:
-#      /nix/store/<extension-output>/nix/store/<postgresql-output>/...
-#    Directly after the installPhase, we'll move the files in the right folder.
-#    This seems to work consistently across all extensions we have in nixpkgs right now.
-#    Of course, it would break down for any extension that doesn't support DESTDIR -
-#    but that just means PGXS is not used either, so that's OK.
-#
-# This last approach is the one we're taking in this file. To make sure the removal of the
-# nested nix/store happens immediately after the installPhase, before any other postInstall
-# hooks run, this needs to be run in an override of `mkDerivation` and not in a setup hook.
-
-{
-  lib,
-  stdenv,
-  postgresql,
-  nix-update-script,
-}:
-
-args:
-
-let
-  buildPostgresqlExtension =
-    finalAttrs:
-    {
-      enableUpdateScript ? true,
-      ...
-    }@prevAttrs:
-    {
-      passthru =
-        prevAttrs.passthru or { }
-        // lib.optionalAttrs enableUpdateScript {
-          updateScript =
-            prevAttrs.passthru.updateScript or (nix-update-script (
-              lib.optionalAttrs (lib.hasInfix "unstable" prevAttrs.version) {
-                extraArgs = [ "--version=branch" ];
-              }
-            ));
-        };
-
-      strictDeps = true;
-      buildInputs = [ postgresql ] ++ prevAttrs.buildInputs or [ ];
-      nativeBuildInputs = [ postgresql ] ++ prevAttrs.nativeBuildInputs or [ ];
-
-      installFlags = [
-        "DESTDIR=${placeholder "out"}"
-      ] ++ prevAttrs.installFlags or [ ];
-
-      postInstall =
-        ''
-          # DESTDIR + pg_config install the files into
-          # /nix/store/<extension>/nix/store/<postgresql>/...
-          # We'll now remove the /nix/store/<postgresql> part:
-          if [[ -d "$out${postgresql}" ]]; then
-              cp -alt "$out" "$out${postgresql}"/*
-              rm -r "$out${postgresql}"
-          fi
-
-          if [[ -d "$out${postgresql.dev}" ]]; then
-              mkdir -p "''${dev:-$out}"
-              cp -alt "''${dev:-$out}" "$out${postgresql.dev}"/*
-              rm -r "$out${postgresql.dev}"
-          fi
-
-          if [[ -d "$out${postgresql.lib}" ]]; then
-              mkdir -p "''${lib:-$out}"
-              cp -alt "''${lib:-$out}" "$out${postgresql.lib}"/*
-              rm -r "$out${postgresql.lib}"
-          fi
-
-          if [[ -d "$out${postgresql.doc}" ]]; then
-              mkdir -p "''${doc:-$out}"
-              cp -alt "''${doc:-$out}" "$out${postgresql.doc}"/*
-              rm -r "$out${postgresql.doc}"
-          fi
-
-          if [[ -d "$out${postgresql.man}" ]]; then
-              mkdir -p "''${man:-$out}"
-              cp -alt "''${man:-$out}" "$out${postgresql.man}"/*
-              rm -r "$out${postgresql.man}"
-          fi
-
-          # In some cases (postgis) parts of the install script
-          # actually work "OK", before we add DESTDIR, so some
-          # files end up in
-          # /nix/store/<extension>/nix/store/<extension>/...
-          if [[ -d "$out$out" ]]; then
-              cp -alt "$out" "$out$out"/*
-              rm -r "$out$out"
-          fi
-
-          if [[ -d "$out/nix/store" ]]; then
-              if ! rmdir "$out/nix/store" "$out/nix"; then
-                find "$out/nix"
-                nixErrorLog 'Found left-overs in $out/nix/store, make sure to move them into $out properly.'
-                exit 1
-              fi
-          fi
-        ''
-        + prevAttrs.postInstall or "";
-    };
-in
-stdenv.mkDerivation (lib.extends buildPostgresqlExtension (lib.toFunction args))
diff --git a/pkgs/servers/sql/postgresql/ext/age.nix b/pkgs/servers/sql/postgresql/ext/age.nix
index ddd93d953313..6c8b5fbd3f57 100644
--- a/pkgs/servers/sql/postgresql/ext/age.nix
+++ b/pkgs/servers/sql/postgresql/ext/age.nix
@@ -1,11 +1,11 @@
 {
   bison,
-  buildPostgresqlExtension,
   fetchFromGitHub,
   flex,
   lib,
   perl,
   postgresql,
+  postgresqlBuildExtension,
   stdenv,
 }:
 
@@ -19,7 +19,7 @@ let
     "13" = "sha256-HR6nnWt/V2a0rD5eHHUsFIZ1y7lmvLz36URt9pPJnCw=";
   };
 in
-buildPostgresqlExtension rec {
+postgresqlBuildExtension rec {
   pname = "age";
   version = "1.5.0-rc0";
 
diff --git a/pkgs/servers/sql/postgresql/ext/anonymizer.nix b/pkgs/servers/sql/postgresql/ext/anonymizer.nix
index 3fdb9e3b78b4..71e7624d2677 100644
--- a/pkgs/servers/sql/postgresql/ext/anonymizer.nix
+++ b/pkgs/servers/sql/postgresql/ext/anonymizer.nix
@@ -1,16 +1,16 @@
 {
-  buildPostgresqlExtension,
   jitSupport,
   lib,
   llvm,
   nixosTests,
   pg-dump-anon,
   postgresql,
+  postgresqlBuildExtension,
   runtimeShell,
   stdenv,
 }:
 
-buildPostgresqlExtension (finalAttrs: {
+postgresqlBuildExtension (finalAttrs: {
   pname = "postgresql_anonymizer";
 
   inherit (pg-dump-anon) version src;
diff --git a/pkgs/servers/sql/postgresql/ext/apache_datasketches.nix b/pkgs/servers/sql/postgresql/ext/apache_datasketches.nix
index 142e6aa6ce3a..fa7200198277 100644
--- a/pkgs/servers/sql/postgresql/ext/apache_datasketches.nix
+++ b/pkgs/servers/sql/postgresql/ext/apache_datasketches.nix
@@ -1,9 +1,9 @@
 {
   boost186,
-  buildPostgresqlExtension,
   fetchFromGitHub,
   lib,
   postgresql,
+  postgresqlBuildExtension,
   postgresqlTestExtension,
   stdenv,
 }:
@@ -28,7 +28,7 @@ let
   };
 in
 
-buildPostgresqlExtension (finalAttrs: {
+postgresqlBuildExtension (finalAttrs: {
   pname = "apache_datasketches";
   inherit version;
 
diff --git a/pkgs/servers/sql/postgresql/ext/citus.nix b/pkgs/servers/sql/postgresql/ext/citus.nix
index e42976419fb9..c28a505310bd 100644
--- a/pkgs/servers/sql/postgresql/ext/citus.nix
+++ b/pkgs/servers/sql/postgresql/ext/citus.nix
@@ -1,14 +1,14 @@
 {
-  buildPostgresqlExtension,
   curl,
   fetchFromGitHub,
   lib,
   lz4,
   postgresql,
+  postgresqlBuildExtension,
   stdenv,
 }:
 
-buildPostgresqlExtension rec {
+postgresqlBuildExtension rec {
   pname = "citus";
   version = "13.0.2";
 
diff --git a/pkgs/servers/sql/postgresql/ext/cstore_fdw.nix b/pkgs/servers/sql/postgresql/ext/cstore_fdw.nix
index 1d49438d08eb..d6abe6b3e8dd 100644
--- a/pkgs/servers/sql/postgresql/ext/cstore_fdw.nix
+++ b/pkgs/servers/sql/postgresql/ext/cstore_fdw.nix
@@ -1,13 +1,13 @@
 {
-  buildPostgresqlExtension,
   fetchFromGitHub,
   lib,
   postgresql,
+  postgresqlBuildExtension,
   protobufc,
   stdenv,
 }:
 
-buildPostgresqlExtension {
+postgresqlBuildExtension {
   pname = "cstore_fdw";
   version = "1.7.0-unstable-2021-03-08";
 
diff --git a/pkgs/servers/sql/postgresql/ext/h3-pg.nix b/pkgs/servers/sql/postgresql/ext/h3-pg.nix
index 9f45ec8d7544..3defcde5699f 100644
--- a/pkgs/servers/sql/postgresql/ext/h3-pg.nix
+++ b/pkgs/servers/sql/postgresql/ext/h3-pg.nix
@@ -1,15 +1,15 @@
 {
-  buildPostgresqlExtension,
   cmake,
   fetchFromGitHub,
   h3_4,
   lib,
   postgresql,
+  postgresqlBuildExtension,
   postgresqlTestExtension,
   stdenv,
 }:
 
-buildPostgresqlExtension (finalAttrs: {
+postgresqlBuildExtension (finalAttrs: {
   pname = "h3-pg";
   version = "4.2.2";
 
diff --git a/pkgs/servers/sql/postgresql/ext/hypopg.nix b/pkgs/servers/sql/postgresql/ext/hypopg.nix
index 47931377fb67..84a47bb9dac0 100644
--- a/pkgs/servers/sql/postgresql/ext/hypopg.nix
+++ b/pkgs/servers/sql/postgresql/ext/hypopg.nix
@@ -1,13 +1,13 @@
 {
-  buildPostgresqlExtension,
   fetchFromGitHub,
   gitUpdater,
   lib,
   postgresql,
+  postgresqlBuildExtension,
   stdenv,
 }:
 
-buildPostgresqlExtension rec {
+postgresqlBuildExtension rec {
   pname = "hypopg";
   version = "1.4.1";
 
diff --git a/pkgs/servers/sql/postgresql/ext/jsonb_deep_sum.nix b/pkgs/servers/sql/postgresql/ext/jsonb_deep_sum.nix
index bfb69e6df0f8..fb6acd607466 100644
--- a/pkgs/servers/sql/postgresql/ext/jsonb_deep_sum.nix
+++ b/pkgs/servers/sql/postgresql/ext/jsonb_deep_sum.nix
@@ -1,12 +1,12 @@
 {
-  buildPostgresqlExtension,
   fetchFromGitHub,
   lib,
   postgresql,
+  postgresqlBuildExtension,
   stdenv,
 }:
 
-buildPostgresqlExtension {
+postgresqlBuildExtension {
   pname = "jsonb_deep_sum";
   version = "0-unstable-2021-12-24";
 
diff --git a/pkgs/servers/sql/postgresql/ext/lantern.nix b/pkgs/servers/sql/postgresql/ext/lantern.nix
index 51150b5e6ec6..3a6275c66686 100644
--- a/pkgs/servers/sql/postgresql/ext/lantern.nix
+++ b/pkgs/servers/sql/postgresql/ext/lantern.nix
@@ -1,15 +1,15 @@
 {
-  buildPostgresqlExtension,
   cmake,
   fetchFromGitHub,
   lib,
   openssl,
   postgresql,
+  postgresqlBuildExtension,
   postgresqlTestExtension,
   stdenv,
 }:
 
-buildPostgresqlExtension (finalAttrs: {
+postgresqlBuildExtension (finalAttrs: {
   pname = "postgresql-lantern";
   version = "0.5.0";
 
diff --git a/pkgs/servers/sql/postgresql/ext/periods.nix b/pkgs/servers/sql/postgresql/ext/periods.nix
index 422c76ae668d..db170862a7ba 100644
--- a/pkgs/servers/sql/postgresql/ext/periods.nix
+++ b/pkgs/servers/sql/postgresql/ext/periods.nix
@@ -1,12 +1,12 @@
 {
-  buildPostgresqlExtension,
   fetchFromGitHub,
   lib,
   postgresql,
+  postgresqlBuildExtension,
   stdenv,
 }:
 
-buildPostgresqlExtension rec {
+postgresqlBuildExtension rec {
   pname = "periods";
   version = "1.2.3";
 
diff --git a/pkgs/servers/sql/postgresql/ext/pg-gvm.nix b/pkgs/servers/sql/postgresql/ext/pg-gvm.nix
index a4761bad5cd0..679374aae167 100644
--- a/pkgs/servers/sql/postgresql/ext/pg-gvm.nix
+++ b/pkgs/servers/sql/postgresql/ext/pg-gvm.nix
@@ -1,5 +1,4 @@
 {
-  buildPostgresqlExtension,
   cmake,
   fetchFromGitHub,
   glib,
@@ -10,9 +9,10 @@
   pcre2,
   pkg-config,
   postgresql,
+  postgresqlBuildExtension,
 }:
 
-buildPostgresqlExtension (finalAttrs: {
+postgresqlBuildExtension (finalAttrs: {
   pname = "pg-gvm";
   version = "22.6.8";
 
diff --git a/pkgs/servers/sql/postgresql/ext/pg-semver.nix b/pkgs/servers/sql/postgresql/ext/pg-semver.nix
index ea8d4c70a4a2..005e7f46bdbc 100644
--- a/pkgs/servers/sql/postgresql/ext/pg-semver.nix
+++ b/pkgs/servers/sql/postgresql/ext/pg-semver.nix
@@ -1,13 +1,13 @@
 {
-  buildPostgresqlExtension,
   fetchFromGitHub,
   lib,
   postgresql,
+  postgresqlBuildExtension,
   postgresqlTestExtension,
   testers,
 }:
 
-buildPostgresqlExtension (finalAttrs: {
+postgresqlBuildExtension (finalAttrs: {
   pname = "pg-semver";
   version = "0.40.0";
 
diff --git a/pkgs/servers/sql/postgresql/ext/pg_auto_failover.nix b/pkgs/servers/sql/postgresql/ext/pg_auto_failover.nix
index dbb723e31049..d041e3dc5863 100644
--- a/pkgs/servers/sql/postgresql/ext/pg_auto_failover.nix
+++ b/pkgs/servers/sql/postgresql/ext/pg_auto_failover.nix
@@ -1,12 +1,12 @@
 {
-  buildPostgresqlExtension,
   fetchFromGitHub,
   lib,
   postgresql,
+  postgresqlBuildExtension,
   stdenv,
 }:
 
-buildPostgresqlExtension rec {
+postgresqlBuildExtension rec {
   pname = "pg_auto_failover";
   version = "2.1";
 
diff --git a/pkgs/servers/sql/postgresql/ext/pg_bigm.nix b/pkgs/servers/sql/postgresql/ext/pg_bigm.nix
index 68daf6bcb3d0..246110923737 100644
--- a/pkgs/servers/sql/postgresql/ext/pg_bigm.nix
+++ b/pkgs/servers/sql/postgresql/ext/pg_bigm.nix
@@ -1,11 +1,11 @@
 {
-  buildPostgresqlExtension,
   fetchFromGitHub,
   lib,
   postgresql,
+  postgresqlBuildExtension,
 }:
 
-buildPostgresqlExtension rec {
+postgresqlBuildExtension rec {
   pname = "pg_bigm";
   version = "1.2-20240606";
 
diff --git a/pkgs/servers/sql/postgresql/ext/pg_byteamagic.nix b/pkgs/servers/sql/postgresql/ext/pg_byteamagic.nix
index 1fdc86a7e9a2..8de8850d04eb 100644
--- a/pkgs/servers/sql/postgresql/ext/pg_byteamagic.nix
+++ b/pkgs/servers/sql/postgresql/ext/pg_byteamagic.nix
@@ -1,13 +1,13 @@
 {
-  buildPostgresqlExtension,
   fetchFromGitHub,
   file,
   lib,
   postgresql,
+  postgresqlBuildExtension,
   postgresqlTestExtension,
 }:
 
-buildPostgresqlExtension (finalAttrs: {
+postgresqlBuildExtension (finalAttrs: {
   pname = "pg_byteamagic";
   version = "0.2.4";
 
diff --git a/pkgs/servers/sql/postgresql/ext/pg_cron.nix b/pkgs/servers/sql/postgresql/ext/pg_cron.nix
index 28befb93aacc..d4cbd3839d79 100644
--- a/pkgs/servers/sql/postgresql/ext/pg_cron.nix
+++ b/pkgs/servers/sql/postgresql/ext/pg_cron.nix
@@ -1,12 +1,12 @@
 {
-  buildPostgresqlExtension,
   fetchFromGitHub,
   lib,
   postgresql,
+  postgresqlBuildExtension,
   stdenv,
 }:
 
-buildPostgresqlExtension rec {
+postgresqlBuildExtension rec {
   pname = "pg_cron";
   version = "1.6.5";
 
diff --git a/pkgs/servers/sql/postgresql/ext/pg_ed25519.nix b/pkgs/servers/sql/postgresql/ext/pg_ed25519.nix
index 4eb97283b5b2..cb975af46a44 100644
--- a/pkgs/servers/sql/postgresql/ext/pg_ed25519.nix
+++ b/pkgs/servers/sql/postgresql/ext/pg_ed25519.nix
@@ -1,12 +1,12 @@
 {
-  buildPostgresqlExtension,
   fetchFromGitLab,
   lib,
   postgresql,
+  postgresqlBuildExtension,
   stdenv,
 }:
 
-buildPostgresqlExtension rec {
+postgresqlBuildExtension rec {
   pname = "pg_ed25519";
   version = "0.2";
 
diff --git a/pkgs/servers/sql/postgresql/ext/pg_hint_plan.nix b/pkgs/servers/sql/postgresql/ext/pg_hint_plan.nix
index 4b4a8c07bc89..4081d5b35f89 100644
--- a/pkgs/servers/sql/postgresql/ext/pg_hint_plan.nix
+++ b/pkgs/servers/sql/postgresql/ext/pg_hint_plan.nix
@@ -1,8 +1,8 @@
 {
-  buildPostgresqlExtension,
   fetchFromGitHub,
   lib,
   postgresql,
+  postgresqlBuildExtension,
   stdenv,
 }:
 
@@ -33,7 +33,7 @@ let
     .${lib.versions.major postgresql.version}
     or (throw "Source for pg_hint_plan is not available for ${postgresql.version}");
 in
-buildPostgresqlExtension {
+postgresqlBuildExtension {
   pname = "pg_hint_plan";
   inherit (source) version;
 
diff --git a/pkgs/servers/sql/postgresql/ext/pg_hll.nix b/pkgs/servers/sql/postgresql/ext/pg_hll.nix
index 4f817d799aeb..429319faa801 100644
--- a/pkgs/servers/sql/postgresql/ext/pg_hll.nix
+++ b/pkgs/servers/sql/postgresql/ext/pg_hll.nix
@@ -1,12 +1,12 @@
 {
-  buildPostgresqlExtension,
   fetchFromGitHub,
   lib,
   postgresql,
+  postgresqlBuildExtension,
   stdenv,
 }:
 
-buildPostgresqlExtension rec {
+postgresqlBuildExtension rec {
   pname = "pg_hll";
   version = "2.18";
 
diff --git a/pkgs/servers/sql/postgresql/ext/pg_ivm.nix b/pkgs/servers/sql/postgresql/ext/pg_ivm.nix
index c652d50dfe89..3ebcf0c57086 100644
--- a/pkgs/servers/sql/postgresql/ext/pg_ivm.nix
+++ b/pkgs/servers/sql/postgresql/ext/pg_ivm.nix
@@ -1,12 +1,12 @@
 {
-  buildPostgresqlExtension,
   fetchFromGitHub,
   lib,
   postgresql,
+  postgresqlBuildExtension,
   stdenv,
 }:
 
-buildPostgresqlExtension rec {
+postgresqlBuildExtension rec {
   pname = "pg_ivm";
   version = "1.9";
 
diff --git a/pkgs/servers/sql/postgresql/ext/pg_libversion.nix b/pkgs/servers/sql/postgresql/ext/pg_libversion.nix
index 979a48128bb1..4b5dbd34b12c 100644
--- a/pkgs/servers/sql/postgresql/ext/pg_libversion.nix
+++ b/pkgs/servers/sql/postgresql/ext/pg_libversion.nix
@@ -1,15 +1,15 @@
 {
-  buildPostgresqlExtension,
   fetchFromGitHub,
   gitUpdater,
   lib,
   libversion,
   pkg-config,
   postgresql,
+  postgresqlBuildExtension,
   stdenv,
 }:
 
-buildPostgresqlExtension (finalAttrs: {
+postgresqlBuildExtension (finalAttrs: {
   pname = "pg_libversion";
   version = "2.0.1";
 
diff --git a/pkgs/servers/sql/postgresql/ext/pg_net.nix b/pkgs/servers/sql/postgresql/ext/pg_net.nix
index fbc8d213a235..698e76de4f50 100644
--- a/pkgs/servers/sql/postgresql/ext/pg_net.nix
+++ b/pkgs/servers/sql/postgresql/ext/pg_net.nix
@@ -1,13 +1,13 @@
 {
-  buildPostgresqlExtension,
   curl,
   fetchFromGitHub,
   lib,
   postgresql,
+  postgresqlBuildExtension,
   stdenv,
 }:
 
-buildPostgresqlExtension rec {
+postgresqlBuildExtension rec {
   pname = "pg_net";
   version = "0.14.0";
 
diff --git a/pkgs/servers/sql/postgresql/ext/pg_partman.nix b/pkgs/servers/sql/postgresql/ext/pg_partman.nix
index af06311a5d3d..6e06529be058 100644
--- a/pkgs/servers/sql/postgresql/ext/pg_partman.nix
+++ b/pkgs/servers/sql/postgresql/ext/pg_partman.nix
@@ -1,12 +1,12 @@
 {
-  buildPostgresqlExtension,
   fetchFromGitHub,
   lib,
   postgresql,
+  postgresqlBuildExtension,
   stdenv,
 }:
 
-buildPostgresqlExtension rec {
+postgresqlBuildExtension rec {
   pname = "pg_partman";
   version = "5.2.4";
 
diff --git a/pkgs/servers/sql/postgresql/ext/pg_rational.nix b/pkgs/servers/sql/postgresql/ext/pg_rational.nix
index a557006142ec..add5ed477aed 100644
--- a/pkgs/servers/sql/postgresql/ext/pg_rational.nix
+++ b/pkgs/servers/sql/postgresql/ext/pg_rational.nix
@@ -1,11 +1,11 @@
 {
-  buildPostgresqlExtension,
   fetchFromGitHub,
   lib,
   postgresql,
+  postgresqlBuildExtension,
 }:
 
-buildPostgresqlExtension rec {
+postgresqlBuildExtension rec {
   pname = "pg_rational";
   version = "0.0.2";
 
diff --git a/pkgs/servers/sql/postgresql/ext/pg_relusage.nix b/pkgs/servers/sql/postgresql/ext/pg_relusage.nix
index a7666c046247..b1195b514140 100644
--- a/pkgs/servers/sql/postgresql/ext/pg_relusage.nix
+++ b/pkgs/servers/sql/postgresql/ext/pg_relusage.nix
@@ -1,12 +1,12 @@
 {
-  buildPostgresqlExtension,
   fetchFromGitHub,
   lib,
   postgresql,
+  postgresqlBuildExtension,
   stdenv,
 }:
 
-buildPostgresqlExtension rec {
+postgresqlBuildExtension rec {
   pname = "pg_relusage";
   version = "0.0.1";
 
diff --git a/pkgs/servers/sql/postgresql/ext/pg_repack.nix b/pkgs/servers/sql/postgresql/ext/pg_repack.nix
index 8368b2ffd672..a785635d0e7d 100644
--- a/pkgs/servers/sql/postgresql/ext/pg_repack.nix
+++ b/pkgs/servers/sql/postgresql/ext/pg_repack.nix
@@ -1,15 +1,15 @@
 {
-  buildPostgresqlExtension,
   fetchFromGitHub,
   gitUpdater,
   lib,
   postgresql,
+  postgresqlBuildExtension,
   postgresqlTestExtension,
   stdenv,
   testers,
 }:
 
-buildPostgresqlExtension (finalAttrs: {
+postgresqlBuildExtension (finalAttrs: {
   pname = "pg_repack";
   version = "1.5.2";
 
diff --git a/pkgs/servers/sql/postgresql/ext/pg_roaringbitmap.nix b/pkgs/servers/sql/postgresql/ext/pg_roaringbitmap.nix
index 8ffe3ed2c13d..8810a6710227 100644
--- a/pkgs/servers/sql/postgresql/ext/pg_roaringbitmap.nix
+++ b/pkgs/servers/sql/postgresql/ext/pg_roaringbitmap.nix
@@ -1,13 +1,13 @@
 {
-  buildPostgresqlExtension,
   fetchFromGitHub,
   lib,
   postgresql,
+  postgresqlBuildExtension,
   postgresqlTestHook,
   stdenv,
 }:
 
-buildPostgresqlExtension (finalAttrs: {
+postgresqlBuildExtension (finalAttrs: {
   pname = "pg_roaringbitmap";
   version = "0.5.4";
 
diff --git a/pkgs/servers/sql/postgresql/ext/pg_safeupdate.nix b/pkgs/servers/sql/postgresql/ext/pg_safeupdate.nix
index c551aca7df8f..8722a7ff7f31 100644
--- a/pkgs/servers/sql/postgresql/ext/pg_safeupdate.nix
+++ b/pkgs/servers/sql/postgresql/ext/pg_safeupdate.nix
@@ -1,8 +1,8 @@
 {
-  buildPostgresqlExtension,
   fetchFromGitHub,
   lib,
   postgresql,
+  postgresqlBuildExtension,
   stdenv,
 }:
 
@@ -31,7 +31,7 @@ with {
 ."${lib.versions.major postgresql.version}"
   or (throw "pg_safeupdate: version specification for pg ${postgresql.version} missing.");
 
-buildPostgresqlExtension rec {
+postgresqlBuildExtension rec {
   pname = "pg-safeupdate";
   inherit version;
 
diff --git a/pkgs/servers/sql/postgresql/ext/pg_similarity.nix b/pkgs/servers/sql/postgresql/ext/pg_similarity.nix
index ab6d97637231..c0fb92f09f2f 100644
--- a/pkgs/servers/sql/postgresql/ext/pg_similarity.nix
+++ b/pkgs/servers/sql/postgresql/ext/pg_similarity.nix
@@ -1,13 +1,13 @@
 {
-  buildPostgresqlExtension,
   fetchFromGitHub,
   fetchpatch,
   lib,
   postgresql,
+  postgresqlBuildExtension,
   stdenv,
 }:
 
-buildPostgresqlExtension {
+postgresqlBuildExtension {
   pname = "pg_similarity";
   version = "pg_similarity_1_0-unstable-2021-01-12";
 
diff --git a/pkgs/servers/sql/postgresql/ext/pg_squeeze.nix b/pkgs/servers/sql/postgresql/ext/pg_squeeze.nix
index 9dfef6a1322a..a0c88f6c66b2 100644
--- a/pkgs/servers/sql/postgresql/ext/pg_squeeze.nix
+++ b/pkgs/servers/sql/postgresql/ext/pg_squeeze.nix
@@ -1,14 +1,14 @@
 {
-  buildPostgresqlExtension,
   fetchFromGitHub,
   lib,
   nix-update-script,
   postgresql,
+  postgresqlBuildExtension,
   postgresqlTestExtension,
   stdenv,
 }:
 
-buildPostgresqlExtension (finalAttrs: {
+postgresqlBuildExtension (finalAttrs: {
   pname = "pg_squeeze";
   version = "${builtins.replaceStrings [ "_" ] [ "." ] (
     lib.strings.removePrefix "REL" finalAttrs.src.rev
diff --git a/pkgs/servers/sql/postgresql/ext/pg_tle.nix b/pkgs/servers/sql/postgresql/ext/pg_tle.nix
index 1d7913aa2f59..e8c45d2a026a 100644
--- a/pkgs/servers/sql/postgresql/ext/pg_tle.nix
+++ b/pkgs/servers/sql/postgresql/ext/pg_tle.nix
@@ -1,11 +1,11 @@
 {
-  buildPostgresqlExtension,
   fetchFromGitHub,
   lib,
   postgresql,
+  postgresqlBuildExtension,
 }:
 
-buildPostgresqlExtension rec {
+postgresqlBuildExtension rec {
   pname = "pg_tle";
   version = "1.4.0";
 
diff --git a/pkgs/servers/sql/postgresql/ext/pg_topn.nix b/pkgs/servers/sql/postgresql/ext/pg_topn.nix
index a6ac3c5ea70e..1c14a028ce12 100644
--- a/pkgs/servers/sql/postgresql/ext/pg_topn.nix
+++ b/pkgs/servers/sql/postgresql/ext/pg_topn.nix
@@ -1,12 +1,12 @@
 {
-  buildPostgresqlExtension,
   fetchFromGitHub,
   lib,
   postgresql,
+  postgresqlBuildExtension,
   stdenv,
 }:
 
-buildPostgresqlExtension rec {
+postgresqlBuildExtension rec {
   pname = "pg_topn";
   version = "2.7.0";
 
diff --git a/pkgs/servers/sql/postgresql/ext/pg_uuidv7.nix b/pkgs/servers/sql/postgresql/ext/pg_uuidv7.nix
index 9f3f766d29ed..157d40e6bc5c 100644
--- a/pkgs/servers/sql/postgresql/ext/pg_uuidv7.nix
+++ b/pkgs/servers/sql/postgresql/ext/pg_uuidv7.nix
@@ -1,12 +1,12 @@
 {
-  buildPostgresqlExtension,
   fetchFromGitHub,
   lib,
   postgresql,
+  postgresqlBuildExtension,
   stdenv,
 }:
 
-buildPostgresqlExtension rec {
+postgresqlBuildExtension rec {
   pname = "pg_uuidv7";
   version = "1.6.0";
 
diff --git a/pkgs/servers/sql/postgresql/ext/pgaudit.nix b/pkgs/servers/sql/postgresql/ext/pgaudit.nix
index 43e76c182529..6036cf42447f 100644
--- a/pkgs/servers/sql/postgresql/ext/pgaudit.nix
+++ b/pkgs/servers/sql/postgresql/ext/pgaudit.nix
@@ -1,10 +1,10 @@
 {
-  buildPostgresqlExtension,
   fetchFromGitHub,
   lib,
   libkrb5,
   openssl,
   postgresql,
+  postgresqlBuildExtension,
   stdenv,
 }:
 
@@ -35,7 +35,7 @@ let
     .${lib.versions.major postgresql.version}
     or (throw "Source for pgaudit is not available for ${postgresql.version}");
 in
-buildPostgresqlExtension {
+postgresqlBuildExtension {
   pname = "pgaudit";
   inherit (source) version;
 
diff --git a/pkgs/servers/sql/postgresql/ext/pgddl.nix b/pkgs/servers/sql/postgresql/ext/pgddl.nix
index fef7a6ef27d7..56b4f617df04 100644
--- a/pkgs/servers/sql/postgresql/ext/pgddl.nix
+++ b/pkgs/servers/sql/postgresql/ext/pgddl.nix
@@ -1,12 +1,12 @@
 {
-  buildPostgresqlExtension,
   fetchFromGitHub,
   lib,
   perl,
   postgresql,
+  postgresqlBuildExtension,
   postgresqlTestExtension,
 }:
-buildPostgresqlExtension (finalAttrs: {
+postgresqlBuildExtension (finalAttrs: {
   pname = "pgddl";
   version = "0.29";
 
diff --git a/pkgs/servers/sql/postgresql/ext/pgjwt.nix b/pkgs/servers/sql/postgresql/ext/pgjwt.nix
index a21ac25e333e..f32eaf7687ed 100644
--- a/pkgs/servers/sql/postgresql/ext/pgjwt.nix
+++ b/pkgs/servers/sql/postgresql/ext/pgjwt.nix
@@ -1,15 +1,15 @@
 {
-  buildPostgresqlExtension,
   fetchFromGitHub,
   lib,
   nixosTests,
   postgresql,
+  postgresqlBuildExtension,
   postgresqlTestExtension,
   stdenv,
   unstableGitUpdater,
 }:
 
-buildPostgresqlExtension (finalAttrs: {
+postgresqlBuildExtension (finalAttrs: {
   pname = "pgjwt";
   version = "0-unstable-2023-03-02";
 
diff --git a/pkgs/servers/sql/postgresql/ext/pgmq.nix b/pkgs/servers/sql/postgresql/ext/pgmq.nix
index c2f1a3559dc5..ea301fb51c3b 100644
--- a/pkgs/servers/sql/postgresql/ext/pgmq.nix
+++ b/pkgs/servers/sql/postgresql/ext/pgmq.nix
@@ -1,12 +1,12 @@
 {
-  buildPostgresqlExtension,
   fetchFromGitHub,
   lib,
   postgresql,
+  postgresqlBuildExtension,
   stdenv,
 }:
 
-buildPostgresqlExtension rec {
+postgresqlBuildExtension rec {
   pname = "pgmq";
   version = "1.5.0";
 
diff --git a/pkgs/servers/sql/postgresql/ext/pgroonga.nix b/pkgs/servers/sql/postgresql/ext/pgroonga.nix
index 68a3da58a1fb..cffadd4cc61f 100644
--- a/pkgs/servers/sql/postgresql/ext/pgroonga.nix
+++ b/pkgs/servers/sql/postgresql/ext/pgroonga.nix
@@ -1,16 +1,16 @@
 {
-  buildPostgresqlExtension,
   fetchFromGitHub,
   groonga,
   lib,
   msgpack-c,
   pkg-config,
   postgresql,
+  postgresqlBuildExtension,
   stdenv,
   xxHash,
 }:
 
-buildPostgresqlExtension rec {
+postgresqlBuildExtension rec {
   pname = "pgroonga";
   version = "4.0.1";
 
diff --git a/pkgs/servers/sql/postgresql/ext/pgrouting.nix b/pkgs/servers/sql/postgresql/ext/pgrouting.nix
index 47aadc39a81f..2702bd676a42 100644
--- a/pkgs/servers/sql/postgresql/ext/pgrouting.nix
+++ b/pkgs/servers/sql/postgresql/ext/pgrouting.nix
@@ -1,15 +1,15 @@
 {
   boost,
-  buildPostgresqlExtension,
   cmake,
   fetchFromGitHub,
   lib,
   perl,
   postgresql,
+  postgresqlBuildExtension,
   stdenv,
 }:
 
-buildPostgresqlExtension rec {
+postgresqlBuildExtension rec {
   pname = "pgrouting";
   version = "3.7.3";
 
diff --git a/pkgs/servers/sql/postgresql/ext/pgsodium.nix b/pkgs/servers/sql/postgresql/ext/pgsodium.nix
index d072c1c75b6c..d4abb4b32aee 100644
--- a/pkgs/servers/sql/postgresql/ext/pgsodium.nix
+++ b/pkgs/servers/sql/postgresql/ext/pgsodium.nix
@@ -1,15 +1,15 @@
 {
   bash,
-  buildPostgresqlExtension,
   fetchFromGitHub,
   lib,
   libsodium,
   postgresql,
+  postgresqlBuildExtension,
   postgresqlTestExtension,
   stdenv,
 }:
 
-buildPostgresqlExtension (finalAttrs: {
+postgresqlBuildExtension (finalAttrs: {
   pname = "pgsodium";
   version = "3.1.9";
 
diff --git a/pkgs/servers/sql/postgresql/ext/pgsql-http.nix b/pkgs/servers/sql/postgresql/ext/pgsql-http.nix
index 3b8b744e5cee..227a1680f8ca 100644
--- a/pkgs/servers/sql/postgresql/ext/pgsql-http.nix
+++ b/pkgs/servers/sql/postgresql/ext/pgsql-http.nix
@@ -1,13 +1,13 @@
 {
-  buildPostgresqlExtension,
   curl,
   fetchFromGitHub,
   lib,
   postgresql,
+  postgresqlBuildExtension,
   stdenv,
 }:
 
-buildPostgresqlExtension rec {
+postgresqlBuildExtension rec {
   pname = "pgsql-http";
   version = "1.6.3";
 
diff --git a/pkgs/servers/sql/postgresql/ext/pgtap.nix b/pkgs/servers/sql/postgresql/ext/pgtap.nix
index 3e0907eaef3b..55d8613adce0 100644
--- a/pkgs/servers/sql/postgresql/ext/pgtap.nix
+++ b/pkgs/servers/sql/postgresql/ext/pgtap.nix
@@ -1,16 +1,16 @@
 {
-  buildPostgresqlExtension,
   fetchFromGitHub,
   lib,
   perl,
   perlPackages,
   postgresql,
+  postgresqlBuildExtension,
   postgresqlTestHook,
   stdenv,
   which,
 }:
 
-buildPostgresqlExtension (finalAttrs: {
+postgresqlBuildExtension (finalAttrs: {
   pname = "pgtap";
   version = "1.3.3";
 
diff --git a/pkgs/servers/sql/postgresql/ext/pgvector.nix b/pkgs/servers/sql/postgresql/ext/pgvector.nix
index 45986b31cbb9..5741e06a7756 100644
--- a/pkgs/servers/sql/postgresql/ext/pgvector.nix
+++ b/pkgs/servers/sql/postgresql/ext/pgvector.nix
@@ -1,12 +1,12 @@
 {
-  buildPostgresqlExtension,
   fetchFromGitHub,
   lib,
   postgresql,
+  postgresqlBuildExtension,
   stdenv,
 }:
 
-buildPostgresqlExtension rec {
+postgresqlBuildExtension rec {
   pname = "pgvector";
   version = "0.8.0";
 
diff --git a/pkgs/servers/sql/postgresql/ext/plpgsql_check.nix b/pkgs/servers/sql/postgresql/ext/plpgsql_check.nix
index e660dc5ee614..8a03799cf1c6 100644
--- a/pkgs/servers/sql/postgresql/ext/plpgsql_check.nix
+++ b/pkgs/servers/sql/postgresql/ext/plpgsql_check.nix
@@ -1,13 +1,13 @@
 {
-  buildPostgresqlExtension,
   fetchFromGitHub,
   lib,
   postgresql,
+  postgresqlBuildExtension,
   postgresqlTestExtension,
   stdenv,
 }:
 
-buildPostgresqlExtension (finalAttrs: {
+postgresqlBuildExtension (finalAttrs: {
   pname = "plpgsql-check";
   version = "2.7.15";
 
diff --git a/pkgs/servers/sql/postgresql/ext/plr.nix b/pkgs/servers/sql/postgresql/ext/plr.nix
index b55812c3f3ce..891a461040ab 100644
--- a/pkgs/servers/sql/postgresql/ext/plr.nix
+++ b/pkgs/servers/sql/postgresql/ext/plr.nix
@@ -1,14 +1,14 @@
 {
   R,
-  buildPostgresqlExtension,
   fetchFromGitHub,
   lib,
   pkg-config,
   postgresql,
+  postgresqlBuildExtension,
   stdenv,
 }:
 
-buildPostgresqlExtension rec {
+postgresqlBuildExtension rec {
   pname = "plr";
   version = "${builtins.replaceStrings [ "_" ] [ "." ] (lib.strings.removePrefix "REL" src.rev)}";
 
diff --git a/pkgs/servers/sql/postgresql/ext/plv8/package.nix b/pkgs/servers/sql/postgresql/ext/plv8/package.nix
index 7ab270d50f04..be8935f42357 100644
--- a/pkgs/servers/sql/postgresql/ext/plv8/package.nix
+++ b/pkgs/servers/sql/postgresql/ext/plv8/package.nix
@@ -1,11 +1,11 @@
 {
-  buildPostgresqlExtension,
   fetchFromGitHub,
   jitSupport,
   lib,
   nodejs_20,
   perl,
   postgresql,
+  postgresqlBuildExtension,
   stdenv,
   # For test
   coreutils,
@@ -16,7 +16,7 @@
 let
   libv8 = nodejs_20.libv8;
 in
-buildPostgresqlExtension (finalAttrs: {
+postgresqlBuildExtension (finalAttrs: {
   pname = "plv8";
   version = "3.2.3";
 
diff --git a/pkgs/servers/sql/postgresql/ext/postgis.nix b/pkgs/servers/sql/postgresql/ext/postgis.nix
index 9a4e46fc2680..ceeebabe76d7 100644
--- a/pkgs/servers/sql/postgresql/ext/postgis.nix
+++ b/pkgs/servers/sql/postgresql/ext/postgis.nix
@@ -1,7 +1,6 @@
 {
   autoconf,
   automake,
-  buildPostgresqlExtension,
   cunit,
   docbook5,
   fetchFromGitHub,
@@ -20,6 +19,7 @@
   perl,
   pkg-config,
   postgresql,
+  postgresqlBuildExtension,
   postgresqlTestExtension,
   postgresqlTestHook,
   proj,
@@ -34,7 +34,7 @@
 let
   gdal = gdalMinimal;
 in
-buildPostgresqlExtension (finalAttrs: {
+postgresqlBuildExtension (finalAttrs: {
   pname = "postgis";
   version = "3.5.2";
 
diff --git a/pkgs/servers/sql/postgresql/ext/repmgr.nix b/pkgs/servers/sql/postgresql/ext/repmgr.nix
index 39087deb9599..dd977bf376f1 100644
--- a/pkgs/servers/sql/postgresql/ext/repmgr.nix
+++ b/pkgs/servers/sql/postgresql/ext/repmgr.nix
@@ -1,15 +1,15 @@
 {
-  buildPostgresqlExtension,
   curl,
   fetchFromGitHub,
   flex,
   json_c,
   lib,
   postgresql,
+  postgresqlBuildExtension,
   stdenv,
 }:
 
-buildPostgresqlExtension rec {
+postgresqlBuildExtension rec {
   pname = "repmgr";
   version = "5.5.0";
 
diff --git a/pkgs/servers/sql/postgresql/ext/rum.nix b/pkgs/servers/sql/postgresql/ext/rum.nix
index 71db60cd5406..1124ab9a445a 100644
--- a/pkgs/servers/sql/postgresql/ext/rum.nix
+++ b/pkgs/servers/sql/postgresql/ext/rum.nix
@@ -1,13 +1,13 @@
 {
-  buildPostgresqlExtension,
   fetchFromGitHub,
   lib,
   postgresql,
+  postgresqlBuildExtension,
   postgresqlTestHook,
   stdenv,
 }:
 
-buildPostgresqlExtension (finalAttrs: {
+postgresqlBuildExtension (finalAttrs: {
   pname = "rum";
   version = "1.3.14";
 
diff --git a/pkgs/servers/sql/postgresql/ext/smlar.nix b/pkgs/servers/sql/postgresql/ext/smlar.nix
index 6906d028fb11..3a2b8e0f930f 100644
--- a/pkgs/servers/sql/postgresql/ext/smlar.nix
+++ b/pkgs/servers/sql/postgresql/ext/smlar.nix
@@ -1,12 +1,12 @@
 {
-  buildPostgresqlExtension,
   fetchgit,
   lib,
   postgresql,
+  postgresqlBuildExtension,
   stdenv,
 }:
 
-buildPostgresqlExtension {
+postgresqlBuildExtension {
   pname = "smlar-unstable";
   version = "2021-11-08";
 
diff --git a/pkgs/servers/sql/postgresql/ext/sqlite_fdw.nix b/pkgs/servers/sql/postgresql/ext/sqlite_fdw.nix
index efac33fa7759..710fb5472042 100644
--- a/pkgs/servers/sql/postgresql/ext/sqlite_fdw.nix
+++ b/pkgs/servers/sql/postgresql/ext/sqlite_fdw.nix
@@ -1,12 +1,12 @@
 {
-  buildPostgresqlExtension,
   fetchFromGitHub,
   lib,
   postgresql,
+  postgresqlBuildExtension,
   sqlite,
 }:
 
-buildPostgresqlExtension rec {
+postgresqlBuildExtension rec {
   pname = "sqlite_fdw";
   version = "2.5.0";
 
diff --git a/pkgs/servers/sql/postgresql/ext/system_stats.nix b/pkgs/servers/sql/postgresql/ext/system_stats.nix
index 5bedbb758df6..88d92d4b547c 100644
--- a/pkgs/servers/sql/postgresql/ext/system_stats.nix
+++ b/pkgs/servers/sql/postgresql/ext/system_stats.nix
@@ -1,11 +1,11 @@
 {
-  buildPostgresqlExtension,
   fetchFromGitHub,
   lib,
   postgresql,
+  postgresqlBuildExtension,
   stdenv,
 }:
-buildPostgresqlExtension rec {
+postgresqlBuildExtension rec {
   pname = "system_stats";
   version = "3.2";
 
diff --git a/pkgs/servers/sql/postgresql/ext/tds_fdw.nix b/pkgs/servers/sql/postgresql/ext/tds_fdw.nix
index 35e4a4811c6e..955131db9425 100644
--- a/pkgs/servers/sql/postgresql/ext/tds_fdw.nix
+++ b/pkgs/servers/sql/postgresql/ext/tds_fdw.nix
@@ -1,14 +1,14 @@
 {
-  buildPostgresqlExtension,
   fetchFromGitHub,
   freetds,
   lib,
   postgresql,
+  postgresqlBuildExtension,
   stdenv,
   unstableGitUpdater,
 }:
 
-buildPostgresqlExtension rec {
+postgresqlBuildExtension rec {
   pname = "tds_fdw";
   version = "2.0.4";
 
diff --git a/pkgs/servers/sql/postgresql/ext/temporal_tables.nix b/pkgs/servers/sql/postgresql/ext/temporal_tables.nix
index 5374607808a3..150f66fde899 100644
--- a/pkgs/servers/sql/postgresql/ext/temporal_tables.nix
+++ b/pkgs/servers/sql/postgresql/ext/temporal_tables.nix
@@ -1,12 +1,12 @@
 {
-  buildPostgresqlExtension,
   fetchFromGitHub,
   lib,
   postgresql,
+  postgresqlBuildExtension,
   stdenv,
 }:
 
-buildPostgresqlExtension rec {
+postgresqlBuildExtension rec {
   pname = "temporal_tables";
   version = "1.2.2";
 
diff --git a/pkgs/servers/sql/postgresql/ext/timescaledb.nix b/pkgs/servers/sql/postgresql/ext/timescaledb.nix
index db4cf085b1cf..a9dcd5cbe07c 100644
--- a/pkgs/servers/sql/postgresql/ext/timescaledb.nix
+++ b/pkgs/servers/sql/postgresql/ext/timescaledb.nix
@@ -1,5 +1,4 @@
 {
-  buildPostgresqlExtension,
   cmake,
   fetchFromGitHub,
   lib,
@@ -7,12 +6,13 @@
   nixosTests,
   openssl,
   postgresql,
+  postgresqlBuildExtension,
   stdenv,
 
   enableUnfree ? true,
 }:
 
-buildPostgresqlExtension rec {
+postgresqlBuildExtension rec {
   pname = "timescaledb${lib.optionalString (!enableUnfree) "-apache"}";
   version = "2.18.2";
 
diff --git a/pkgs/servers/sql/postgresql/ext/wal2json.nix b/pkgs/servers/sql/postgresql/ext/wal2json.nix
index 2ec7d3c44e74..b40e1f5f21e2 100644
--- a/pkgs/servers/sql/postgresql/ext/wal2json.nix
+++ b/pkgs/servers/sql/postgresql/ext/wal2json.nix
@@ -1,12 +1,12 @@
 {
-  buildPostgresqlExtension,
   fetchFromGitHub,
   lib,
   nixosTests,
   postgresql,
+  postgresqlBuildExtension,
 }:
 
-buildPostgresqlExtension rec {
+postgresqlBuildExtension rec {
   pname = "wal2json";
   version = "${builtins.replaceStrings [ "_" ] [ "." ] (
     lib.strings.removePrefix "wal2json_" src.rev
diff --git a/pkgs/servers/sql/postgresql/generic.nix b/pkgs/servers/sql/postgresql/generic.nix
index ee3e2936b8fe..0a2dee57c66a 100644
--- a/pkgs/servers/sql/postgresql/generic.nix
+++ b/pkgs/servers/sql/postgresql/generic.nix
@@ -452,7 +452,7 @@ let
                     }
                     // extraArgs
                   );
-                buildPostgresqlExtension = newSuper.callPackage ./buildPostgresqlExtension.nix { };
+                postgresqlBuildExtension = newSuper.callPackage ./postgresqlBuildExtension.nix { };
               };
               newSelf = self // scope;
               newSuper = {
diff --git a/pkgs/servers/sql/postgresql/postgresqlBuildExtension.nix b/pkgs/servers/sql/postgresql/postgresqlBuildExtension.nix
new file mode 100644
index 000000000000..9ea82fb80f84
--- /dev/null
+++ b/pkgs/servers/sql/postgresql/postgresqlBuildExtension.nix
@@ -0,0 +1,149 @@
+# PostgreSQL's build system for extensions (PGXS) makes the following assumptions:
+# - All extensions will be installed in the same prefix as PostgreSQL itself.
+# - pg_config is able to return the correct paths for bindir/libdir/datadir etc.
+#
+# Both of those assumptions break with nix. Since each extension is a separate
+# derivation, we need to put all its files into a different folder. At the same
+# time, pg_config only points to the PostgreSQL derivation's paths.
+#
+# When building extensions, the paths provided by pg_config are used for two
+# purposes:
+# - To find postgres libs and headers and reference those paths via -L and -I flags.
+# - To determine the correct install directory.
+#
+# The PGXS Makefiles also support an environment variable DESTDIR, which is added as
+# a prefix to all install locations. This is primarily used for temporary installs
+# while running the test suite. Since pg_config returns absolute paths to /nix/store
+# for us, using DESTDIR will result in install locations of the form:
+#   $DESTIDR/nix/store/<postgresql-output>/...
+#
+# In multiple iterations, the following approaches have been tried to work around all
+# of this:
+# 1. For a long time, all extensions in nixpkgs just overwrote the installPhase
+#    and moved the respective files to the correct location manually. This approach
+#    is not maintainable, because whenever upstream adds a new file, we'd have to
+#    make sure the file is correctly installed as well. Additionally, it makes adding
+#    a new extension harder than it should be.
+#
+# 2. A wrapper around pg_config could just replace the returned paths with paths to
+#    $out of currently building derivation, i.e. the extension. This works for install-
+#    ation, but breaks for any of the libs and headers the extension needs from postgres
+#    itself.
+#
+# 3. A variation of 2., but make the pg_config wrapper only return the changed paths
+#    during the installPahse. During configure and build, it would return the regular
+#    paths to the PostgreSQL derivation. This works better, but not for every case.
+#    Some extensions try to be smarter and search for the "postgres" binary to deduce
+#    the necessary paths from that. Those would still need special handling.
+#
+# 4. Use the fact that DESTDIR is prepended to every installation directory - and only
+#    there, to run a replacement of all Makefiles in postgres' lib/pgxs/ folder and
+#    all Makefiles in the extension's source. "$DESTDIR/$bindir" can be replaced with
+#    "$out/bin" etc. - thus mapping the installPhase directly into the right output.
+#    This works beautifully - for the majority of cases. But it doesn't work for
+#    some extensions that use CMake. And it doesn't work for some extensions that use
+#    custom variables instead of the default "bindir" and friends.
+#
+# 5. Just set DESTDIR to the extensions's output and then clean up afterward. This will
+#    result in paths like this:
+#      /nix/store/<extension-output>/nix/store/<postgresql-output>/...
+#    Directly after the installPhase, we'll move the files in the right folder.
+#    This seems to work consistently across all extensions we have in nixpkgs right now.
+#    Of course, it would break down for any extension that doesn't support DESTDIR -
+#    but that just means PGXS is not used either, so that's OK.
+#
+# This last approach is the one we're taking in this file. To make sure the removal of the
+# nested nix/store happens immediately after the installPhase, before any other postInstall
+# hooks run, this needs to be run in an override of `mkDerivation` and not in a setup hook.
+
+{
+  lib,
+  stdenv,
+  postgresql,
+  nix-update-script,
+}:
+
+args:
+
+let
+  postgresqlBuildExtension =
+    finalAttrs:
+    {
+      enableUpdateScript ? true,
+      ...
+    }@prevAttrs:
+    {
+      passthru =
+        prevAttrs.passthru or { }
+        // lib.optionalAttrs enableUpdateScript {
+          updateScript =
+            prevAttrs.passthru.updateScript or (nix-update-script (
+              lib.optionalAttrs (lib.hasInfix "unstable" prevAttrs.version) {
+                extraArgs = [ "--version=branch" ];
+              }
+            ));
+        };
+
+      strictDeps = true;
+      buildInputs = [ postgresql ] ++ prevAttrs.buildInputs or [ ];
+      nativeBuildInputs = [ postgresql ] ++ prevAttrs.nativeBuildInputs or [ ];
+
+      installFlags = [
+        "DESTDIR=${placeholder "out"}"
+      ] ++ prevAttrs.installFlags or [ ];
+
+      postInstall =
+        ''
+          # DESTDIR + pg_config install the files into
+          # /nix/store/<extension>/nix/store/<postgresql>/...
+          # We'll now remove the /nix/store/<postgresql> part:
+          if [[ -d "$out${postgresql}" ]]; then
+              cp -alt "$out" "$out${postgresql}"/*
+              rm -r "$out${postgresql}"
+          fi
+
+          if [[ -d "$out${postgresql.dev}" ]]; then
+              mkdir -p "''${dev:-$out}"
+              cp -alt "''${dev:-$out}" "$out${postgresql.dev}"/*
+              rm -r "$out${postgresql.dev}"
+          fi
+
+          if [[ -d "$out${postgresql.lib}" ]]; then
+              mkdir -p "''${lib:-$out}"
+              cp -alt "''${lib:-$out}" "$out${postgresql.lib}"/*
+              rm -r "$out${postgresql.lib}"
+          fi
+
+          if [[ -d "$out${postgresql.doc}" ]]; then
+              mkdir -p "''${doc:-$out}"
+              cp -alt "''${doc:-$out}" "$out${postgresql.doc}"/*
+              rm -r "$out${postgresql.doc}"
+          fi
+
+          if [[ -d "$out${postgresql.man}" ]]; then
+              mkdir -p "''${man:-$out}"
+              cp -alt "''${man:-$out}" "$out${postgresql.man}"/*
+              rm -r "$out${postgresql.man}"
+          fi
+
+          # In some cases (postgis) parts of the install script
+          # actually work "OK", before we add DESTDIR, so some
+          # files end up in
+          # /nix/store/<extension>/nix/store/<extension>/...
+          if [[ -d "$out$out" ]]; then
+              cp -alt "$out" "$out$out"/*
+              rm -r "$out$out"
+          fi
+
+          if [[ -d "$out/nix/store" ]]; then
+              if ! rmdir "$out/nix/store" "$out/nix"; then
+                find "$out/nix"
+                nixErrorLog 'Found left-overs in $out/nix/store, make sure to move them into $out properly.'
+                exit 1
+              fi
+          fi
+        ''
+        + prevAttrs.postInstall or "";
+    };
+in
+stdenv.mkDerivation (lib.extends postgresqlBuildExtension (lib.toFunction args))
