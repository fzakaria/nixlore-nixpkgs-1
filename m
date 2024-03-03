From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/15] postgresql: refactor to move packages.nix to ext/default.nix (1/2)
Date: Sun, 03 Mar 2024 11:38:11 +0000
Message-ID: <292993.patch.9ef7195e08f0@nixpkgs.nixlore.dev>
In-Reply-To: <292993@nixpkgs.nixlore.dev>
References: <292993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292993/commits/9ef7195e08f0a546f4d130c752dfaa21c0ddbfea
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit is split up into two commits to allow git to detect renames,
make rebasing easier and allow a working entry in .git-blame-ignore-revs.

To allow bisecting we allow evaluation on every commit by moving the extensions
into ext/ext/ first and back to ext/ with the next commit.
---
 pkgs/servers/sql/postgresql/default.nix       |   2 +-
 pkgs/servers/sql/postgresql/ext/age.nix       |  75 ---------
 .../postgresql/ext/apache_datasketches.nix    |  77 ----------
 pkgs/servers/sql/postgresql/ext/citus.nix     |  52 -------
 .../servers/sql/postgresql/ext/cstore_fdw.nix |  33 ----
 pkgs/servers/sql/postgresql/ext/default.nix   | 107 +++++++++++++
 pkgs/servers/sql/postgresql/ext/ext/age.nix   |  75 +++++++++
 .../ext/ext/apache_datasketches.nix           |  77 ++++++++++
 pkgs/servers/sql/postgresql/ext/ext/citus.nix |  52 +++++++
 .../sql/postgresql/ext/ext/cstore_fdw.nix     |  33 ++++
 pkgs/servers/sql/postgresql/ext/ext/h3-pg.nix |  76 ++++++++++
 .../servers/sql/postgresql/ext/ext/hypopg.nix |  29 ++++
 .../sql/postgresql/ext/ext/jsonb_deep_sum.nix |  31 ++++
 .../sql/postgresql/ext/ext/lantern.nix        |  79 ++++++++++
 .../sql/postgresql/ext/ext/periods.nix        |  29 ++++
 .../postgresql/ext/ext/pg_auto_failover.nix   |  31 ++++
 .../sql/postgresql/ext/ext/pg_bigm.nix        |  39 +++++
 .../sql/postgresql/ext/ext/pg_cron.nix        |  32 ++++
 .../sql/postgresql/ext/ext/pg_ed25519.nix     |  32 ++++
 .../sql/postgresql/ext/ext/pg_embedding.nix   |  29 ++++
 .../sql/postgresql/ext/ext/pg_hint_plan.nix   |  58 +++++++
 .../servers/sql/postgresql/ext/ext/pg_hll.nix |  30 ++++
 .../servers/sql/postgresql/ext/ext/pg_ivm.nix |  31 ++++
 .../servers/sql/postgresql/ext/ext/pg_net.nix |  34 +++++
 .../sql/postgresql/ext/ext/pg_partman.nix     |  34 +++++
 .../sql/postgresql/ext/ext/pg_rational.nix    |  39 +++++
 .../sql/postgresql/ext/ext/pg_relusage.nix    |  29 ++++
 .../sql/postgresql/ext/ext/pg_repack.nix      |  66 ++++++++
 .../sql/postgresql/ext/ext/pg_safeupdate.nix  |  28 ++++
 .../sql/postgresql/ext/ext/pg_similarity.nix  |  32 ++++
 .../sql/postgresql/ext/ext/pg_squeeze.nix     |  67 ++++++++
 .../sql/postgresql/ext/ext/pg_topn.nix        |  32 ++++
 .../sql/postgresql/ext/ext/pg_uuidv7.nix      |  34 +++++
 .../sql/postgresql/ext/ext/pgaudit.nix        |  56 +++++++
 pkgs/servers/sql/postgresql/ext/ext/pgjwt.nix |  31 ++++
 .../sql/postgresql/ext/ext/pgroonga.nix       |  44 ++++++
 .../sql/postgresql/ext/ext/pgrouting.nix      |  31 ++++
 .../sql/postgresql/ext/ext/pgsodium.nix       |  73 +++++++++
 .../sql/postgresql/ext/ext/pgsql-http.nix     |  30 ++++
 pkgs/servers/sql/postgresql/ext/ext/pgtap.nix |  65 ++++++++
 .../sql/postgresql/ext/ext/pgvector.nix       |  30 ++++
 .../sql/postgresql/ext/ext/plpgsql_check.nix  |  46 ++++++
 pkgs/servers/sql/postgresql/ext/ext/plr.nix   |  31 ++++
 ...001-build-Allow-using-V8-from-system.patch |  47 ++++++
 .../sql/postgresql/ext/ext/plv8/default.nix   | 143 ++++++++++++++++++
 .../sql/postgresql/ext/ext/postgis.nix        |  87 +++++++++++
 .../ext/ext/promscale_extension.nix           |  59 ++++++++
 .../servers/sql/postgresql/ext/ext/repmgr.nix |  46 ++++++
 pkgs/servers/sql/postgresql/ext/ext/rum.nix   |  31 ++++
 pkgs/servers/sql/postgresql/ext/ext/smlar.nix |  30 ++++
 .../sql/postgresql/ext/ext/tds_fdw.nix        |  33 ++++
 .../postgresql/ext/ext/temporal_tables.nix    |  29 ++++
 .../sql/postgresql/ext/ext/timescaledb.nix    |  44 ++++++
 .../ext/ext/timescaledb_toolkit.nix           |  67 ++++++++
 .../sql/postgresql/ext/ext/tsearch_extras.nix |  28 ++++
 pkgs/servers/sql/postgresql/ext/ext/tsja.nix  |  45 ++++++
 .../sql/postgresql/ext/ext/wal2json.nix       |  31 ++++
 pkgs/servers/sql/postgresql/ext/h3-pg.nix     |  76 ----------
 pkgs/servers/sql/postgresql/ext/hypopg.nix    |  29 ----
 .../sql/postgresql/ext/jsonb_deep_sum.nix     |  31 ----
 pkgs/servers/sql/postgresql/ext/lantern.nix   |  79 ----------
 pkgs/servers/sql/postgresql/ext/periods.nix   |  29 ----
 .../sql/postgresql/ext/pg_auto_failover.nix   |  31 ----
 pkgs/servers/sql/postgresql/ext/pg_bigm.nix   |  39 -----
 pkgs/servers/sql/postgresql/ext/pg_cron.nix   |  32 ----
 .../servers/sql/postgresql/ext/pg_ed25519.nix |  32 ----
 .../sql/postgresql/ext/pg_embedding.nix       |  29 ----
 .../sql/postgresql/ext/pg_hint_plan.nix       |  58 -------
 pkgs/servers/sql/postgresql/ext/pg_hll.nix    |  30 ----
 pkgs/servers/sql/postgresql/ext/pg_ivm.nix    |  31 ----
 pkgs/servers/sql/postgresql/ext/pg_net.nix    |  34 -----
 .../servers/sql/postgresql/ext/pg_partman.nix |  34 -----
 .../sql/postgresql/ext/pg_rational.nix        |  39 -----
 .../sql/postgresql/ext/pg_relusage.nix        |  29 ----
 pkgs/servers/sql/postgresql/ext/pg_repack.nix |  66 --------
 .../sql/postgresql/ext/pg_safeupdate.nix      |  28 ----
 .../sql/postgresql/ext/pg_similarity.nix      |  32 ----
 .../servers/sql/postgresql/ext/pg_squeeze.nix |  67 --------
 pkgs/servers/sql/postgresql/ext/pg_topn.nix   |  32 ----
 pkgs/servers/sql/postgresql/ext/pg_uuidv7.nix |  34 -----
 pkgs/servers/sql/postgresql/ext/pgaudit.nix   |  56 -------
 pkgs/servers/sql/postgresql/ext/pgjwt.nix     |  31 ----
 pkgs/servers/sql/postgresql/ext/pgroonga.nix  |  44 ------
 pkgs/servers/sql/postgresql/ext/pgrouting.nix |  31 ----
 pkgs/servers/sql/postgresql/ext/pgsodium.nix  |  73 ---------
 .../servers/sql/postgresql/ext/pgsql-http.nix |  30 ----
 pkgs/servers/sql/postgresql/ext/pgtap.nix     |  65 --------
 pkgs/servers/sql/postgresql/ext/pgvector.nix  |  30 ----
 .../sql/postgresql/ext/plpgsql_check.nix      |  46 ------
 pkgs/servers/sql/postgresql/ext/plr.nix       |  31 ----
 ...001-build-Allow-using-V8-from-system.patch |  47 ------
 .../sql/postgresql/ext/plv8/default.nix       | 143 ------------------
 pkgs/servers/sql/postgresql/ext/postgis.nix   |  87 -----------
 .../postgresql/ext/promscale_extension.nix    |  59 --------
 pkgs/servers/sql/postgresql/ext/repmgr.nix    |  46 ------
 pkgs/servers/sql/postgresql/ext/rum.nix       |  31 ----
 pkgs/servers/sql/postgresql/ext/smlar.nix     |  30 ----
 pkgs/servers/sql/postgresql/ext/tds_fdw.nix   |  33 ----
 .../sql/postgresql/ext/temporal_tables.nix    |  29 ----
 .../sql/postgresql/ext/timescaledb.nix        |  44 ------
 .../postgresql/ext/timescaledb_toolkit.nix    |  67 --------
 .../sql/postgresql/ext/tsearch_extras.nix     |  28 ----
 pkgs/servers/sql/postgresql/ext/tsja.nix      |  45 ------
 pkgs/servers/sql/postgresql/ext/wal2json.nix  |  31 ----
 pkgs/servers/sql/postgresql/packages.nix      | 107 -------------
 105 files changed, 2423 insertions(+), 2423 deletions(-)
 delete mode 100644 pkgs/servers/sql/postgresql/ext/age.nix
 delete mode 100644 pkgs/servers/sql/postgresql/ext/apache_datasketches.nix
 delete mode 100644 pkgs/servers/sql/postgresql/ext/citus.nix
 delete mode 100644 pkgs/servers/sql/postgresql/ext/cstore_fdw.nix
 create mode 100644 pkgs/servers/sql/postgresql/ext/default.nix
 create mode 100644 pkgs/servers/sql/postgresql/ext/ext/age.nix
 create mode 100644 pkgs/servers/sql/postgresql/ext/ext/apache_datasketches.nix
 create mode 100644 pkgs/servers/sql/postgresql/ext/ext/citus.nix
 create mode 100644 pkgs/servers/sql/postgresql/ext/ext/cstore_fdw.nix
 create mode 100644 pkgs/servers/sql/postgresql/ext/ext/h3-pg.nix
 create mode 100644 pkgs/servers/sql/postgresql/ext/ext/hypopg.nix
 create mode 100644 pkgs/servers/sql/postgresql/ext/ext/jsonb_deep_sum.nix
 create mode 100644 pkgs/servers/sql/postgresql/ext/ext/lantern.nix
 create mode 100644 pkgs/servers/sql/postgresql/ext/ext/periods.nix
 create mode 100644 pkgs/servers/sql/postgresql/ext/ext/pg_auto_failover.nix
 create mode 100644 pkgs/servers/sql/postgresql/ext/ext/pg_bigm.nix
 create mode 100644 pkgs/servers/sql/postgresql/ext/ext/pg_cron.nix
 create mode 100644 pkgs/servers/sql/postgresql/ext/ext/pg_ed25519.nix
 create mode 100644 pkgs/servers/sql/postgresql/ext/ext/pg_embedding.nix
 create mode 100644 pkgs/servers/sql/postgresql/ext/ext/pg_hint_plan.nix
 create mode 100644 pkgs/servers/sql/postgresql/ext/ext/pg_hll.nix
 create mode 100644 pkgs/servers/sql/postgresql/ext/ext/pg_ivm.nix
 create mode 100644 pkgs/servers/sql/postgresql/ext/ext/pg_net.nix
 create mode 100644 pkgs/servers/sql/postgresql/ext/ext/pg_partman.nix
 create mode 100644 pkgs/servers/sql/postgresql/ext/ext/pg_rational.nix
 create mode 100644 pkgs/servers/sql/postgresql/ext/ext/pg_relusage.nix
 create mode 100644 pkgs/servers/sql/postgresql/ext/ext/pg_repack.nix
 create mode 100644 pkgs/servers/sql/postgresql/ext/ext/pg_safeupdate.nix
 create mode 100644 pkgs/servers/sql/postgresql/ext/ext/pg_similarity.nix
 create mode 100644 pkgs/servers/sql/postgresql/ext/ext/pg_squeeze.nix
 create mode 100644 pkgs/servers/sql/postgresql/ext/ext/pg_topn.nix
 create mode 100644 pkgs/servers/sql/postgresql/ext/ext/pg_uuidv7.nix
 create mode 100644 pkgs/servers/sql/postgresql/ext/ext/pgaudit.nix
 create mode 100644 pkgs/servers/sql/postgresql/ext/ext/pgjwt.nix
 create mode 100644 pkgs/servers/sql/postgresql/ext/ext/pgroonga.nix
 create mode 100644 pkgs/servers/sql/postgresql/ext/ext/pgrouting.nix
 create mode 100644 pkgs/servers/sql/postgresql/ext/ext/pgsodium.nix
 create mode 100644 pkgs/servers/sql/postgresql/ext/ext/pgsql-http.nix
 create mode 100644 pkgs/servers/sql/postgresql/ext/ext/pgtap.nix
 create mode 100644 pkgs/servers/sql/postgresql/ext/ext/pgvector.nix
 create mode 100644 pkgs/servers/sql/postgresql/ext/ext/plpgsql_check.nix
 create mode 100644 pkgs/servers/sql/postgresql/ext/ext/plr.nix
 create mode 100644 pkgs/servers/sql/postgresql/ext/ext/plv8/0001-build-Allow-using-V8-from-system.patch
 create mode 100644 pkgs/servers/sql/postgresql/ext/ext/plv8/default.nix
 create mode 100644 pkgs/servers/sql/postgresql/ext/ext/postgis.nix
 create mode 100644 pkgs/servers/sql/postgresql/ext/ext/promscale_extension.nix
 create mode 100644 pkgs/servers/sql/postgresql/ext/ext/repmgr.nix
 create mode 100644 pkgs/servers/sql/postgresql/ext/ext/rum.nix
 create mode 100644 pkgs/servers/sql/postgresql/ext/ext/smlar.nix
 create mode 100644 pkgs/servers/sql/postgresql/ext/ext/tds_fdw.nix
 create mode 100644 pkgs/servers/sql/postgresql/ext/ext/temporal_tables.nix
 create mode 100644 pkgs/servers/sql/postgresql/ext/ext/timescaledb.nix
 create mode 100644 pkgs/servers/sql/postgresql/ext/ext/timescaledb_toolkit.nix
 create mode 100644 pkgs/servers/sql/postgresql/ext/ext/tsearch_extras.nix
 create mode 100644 pkgs/servers/sql/postgresql/ext/ext/tsja.nix
 create mode 100644 pkgs/servers/sql/postgresql/ext/ext/wal2json.nix
 delete mode 100644 pkgs/servers/sql/postgresql/ext/h3-pg.nix
 delete mode 100644 pkgs/servers/sql/postgresql/ext/hypopg.nix
 delete mode 100644 pkgs/servers/sql/postgresql/ext/jsonb_deep_sum.nix
 delete mode 100644 pkgs/servers/sql/postgresql/ext/lantern.nix
 delete mode 100644 pkgs/servers/sql/postgresql/ext/periods.nix
 delete mode 100644 pkgs/servers/sql/postgresql/ext/pg_auto_failover.nix
 delete mode 100644 pkgs/servers/sql/postgresql/ext/pg_bigm.nix
 delete mode 100644 pkgs/servers/sql/postgresql/ext/pg_cron.nix
 delete mode 100644 pkgs/servers/sql/postgresql/ext/pg_ed25519.nix
 delete mode 100644 pkgs/servers/sql/postgresql/ext/pg_embedding.nix
 delete mode 100644 pkgs/servers/sql/postgresql/ext/pg_hint_plan.nix
 delete mode 100644 pkgs/servers/sql/postgresql/ext/pg_hll.nix
 delete mode 100644 pkgs/servers/sql/postgresql/ext/pg_ivm.nix
 delete mode 100644 pkgs/servers/sql/postgresql/ext/pg_net.nix
 delete mode 100644 pkgs/servers/sql/postgresql/ext/pg_partman.nix
 delete mode 100644 pkgs/servers/sql/postgresql/ext/pg_rational.nix
 delete mode 100644 pkgs/servers/sql/postgresql/ext/pg_relusage.nix
 delete mode 100644 pkgs/servers/sql/postgresql/ext/pg_repack.nix
 delete mode 100644 pkgs/servers/sql/postgresql/ext/pg_safeupdate.nix
 delete mode 100644 pkgs/servers/sql/postgresql/ext/pg_similarity.nix
 delete mode 100644 pkgs/servers/sql/postgresql/ext/pg_squeeze.nix
 delete mode 100644 pkgs/servers/sql/postgresql/ext/pg_topn.nix
 delete mode 100644 pkgs/servers/sql/postgresql/ext/pg_uuidv7.nix
 delete mode 100644 pkgs/servers/sql/postgresql/ext/pgaudit.nix
 delete mode 100644 pkgs/servers/sql/postgresql/ext/pgjwt.nix
 delete mode 100644 pkgs/servers/sql/postgresql/ext/pgroonga.nix
 delete mode 100644 pkgs/servers/sql/postgresql/ext/pgrouting.nix
 delete mode 100644 pkgs/servers/sql/postgresql/ext/pgsodium.nix
 delete mode 100644 pkgs/servers/sql/postgresql/ext/pgsql-http.nix
 delete mode 100644 pkgs/servers/sql/postgresql/ext/pgtap.nix
 delete mode 100644 pkgs/servers/sql/postgresql/ext/pgvector.nix
 delete mode 100644 pkgs/servers/sql/postgresql/ext/plpgsql_check.nix
 delete mode 100644 pkgs/servers/sql/postgresql/ext/plr.nix
 delete mode 100644 pkgs/servers/sql/postgresql/ext/plv8/0001-build-Allow-using-V8-from-system.patch
 delete mode 100644 pkgs/servers/sql/postgresql/ext/plv8/default.nix
 delete mode 100644 pkgs/servers/sql/postgresql/ext/postgis.nix
 delete mode 100644 pkgs/servers/sql/postgresql/ext/promscale_extension.nix
 delete mode 100644 pkgs/servers/sql/postgresql/ext/repmgr.nix
 delete mode 100644 pkgs/servers/sql/postgresql/ext/rum.nix
 delete mode 100644 pkgs/servers/sql/postgresql/ext/smlar.nix
 delete mode 100644 pkgs/servers/sql/postgresql/ext/tds_fdw.nix
 delete mode 100644 pkgs/servers/sql/postgresql/ext/temporal_tables.nix
 delete mode 100644 pkgs/servers/sql/postgresql/ext/timescaledb.nix
 delete mode 100644 pkgs/servers/sql/postgresql/ext/timescaledb_toolkit.nix
 delete mode 100644 pkgs/servers/sql/postgresql/ext/tsearch_extras.nix
 delete mode 100644 pkgs/servers/sql/postgresql/ext/tsja.nix
 delete mode 100644 pkgs/servers/sql/postgresql/ext/wal2json.nix
 delete mode 100644 pkgs/servers/sql/postgresql/packages.nix

diff --git a/pkgs/servers/sql/postgresql/default.nix b/pkgs/servers/sql/postgresql/default.nix
index cfb9553a6d03..015150bfd7a4 100644
--- a/pkgs/servers/sql/postgresql/default.nix
+++ b/pkgs/servers/sql/postgresql/default.nix
@@ -283,7 +283,7 @@ let
         };
         newSelf = self // scope;
         newSuper = { callPackage = newScope (scope // this.pkgs); };
-      in import ./packages.nix newSelf newSuper;
+      in import ./ext newSelf newSuper;
 
       withPackages = postgresqlWithPackages {
                        inherit makeWrapper buildEnv;
diff --git a/pkgs/servers/sql/postgresql/ext/age.nix b/pkgs/servers/sql/postgresql/ext/age.nix
deleted file mode 100644
index fb5d84992582..000000000000
--- a/pkgs/servers/sql/postgresql/ext/age.nix
+++ /dev/null
@@ -1,75 +0,0 @@
-{ lib, stdenv, bison, fetchFromGitHub, flex, perl, postgresql }:
-
-let
-  hashes = {
-    "16" = "sha256-sXh/vmGyYj00ALfFVdeql2DZ6nCJQDNKyNgzlOZnPAw=";
-    "15" = "sha256-webZWgWZGnSoXwTpk816tjbtHV1UIlXkogpBDAEL4gM=";
-    "14" = "sha256-jZXhcYBubpjIJ8M5JHXKV5f6VK/2BkypH3P7nLxZz3E=";
-    "13" = "sha256-HR6nnWt/V2a0rD5eHHUsFIZ1y7lmvLz36URt9pPJnCw=";
-    "12" = "sha256-JFNk17ESsIt20dwXrfBkQ5E6DbZzN/Q9eS6+WjCXGd4=";
-  };
-in
-stdenv.mkDerivation rec {
-  pname = "age";
-  version = "1.5.0-rc0";
-
-  src = fetchFromGitHub {
-    owner = "apache";
-    repo = "age";
-    rev = "PG${lib.versions.major postgresql.version}/v${builtins.replaceStrings ["."] ["_"] version}";
-    hash = hashes.${lib.versions.major postgresql.version} or (throw "Source for Age is not available for ${postgresql.version}");
-  };
-
-  buildInputs = [ postgresql ];
-
-  makeFlags = [
-    "BISON=${bison}/bin/bison"
-    "FLEX=${flex}/bin/flex"
-    "PERL=${perl}/bin/perl"
-  ];
-
-  installPhase = ''
-    install -D -t $out/lib *${postgresql.dlSuffix}
-    install -D -t $out/share/postgresql/extension *.sql
-    install -D -t $out/share/postgresql/extension *.control
-  '';
-
-  passthru.tests = stdenv.mkDerivation {
-    inherit version src;
-
-    pname = "age-regression";
-
-    dontConfigure = true;
-
-    buildPhase = let
-      postgresqlAge = postgresql.withPackages (ps: [ ps.age ]);
-    in ''
-      # The regression tests need to be run in the order specified in the Makefile.
-      echo -e "include Makefile\nfiles:\n\t@echo \$(REGRESS)" > Makefile.regress
-      REGRESS_TESTS=$(make -f Makefile.regress files)
-
-      ${postgresql}/lib/pgxs/src/test/regress/pg_regress \
-        --inputdir=./ \
-        --bindir='${postgresqlAge}/bin' \
-        --encoding=UTF-8 \
-        --load-extension=age \
-        --inputdir=./regress --outputdir=./regress --temp-instance=./regress/instance \
-        --port=61958 --dbname=contrib_regression \
-        $REGRESS_TESTS
-    '';
-
-    installPhase = ''
-      touch $out
-    '';
-  };
-
-  meta = with lib; {
-    broken = !builtins.elem (versions.major postgresql.version) (builtins.attrNames hashes);
-    description = "A graph database extension for PostgreSQL";
-    homepage = "https://age.apache.org/";
-    changelog = "https://github.com/apache/age/raw/v${src.rev}/RELEASE";
-    maintainers = with maintainers; [ ];
-    platforms = postgresql.meta.platforms;
-    license = licenses.asl20;
-  };
-}
diff --git a/pkgs/servers/sql/postgresql/ext/apache_datasketches.nix b/pkgs/servers/sql/postgresql/ext/apache_datasketches.nix
deleted file mode 100644
index e146ec04175e..000000000000
--- a/pkgs/servers/sql/postgresql/ext/apache_datasketches.nix
+++ /dev/null
@@ -1,77 +0,0 @@
-{ stdenv, lib, fetchFromGitHub, postgresql, boost182, nixosTests }:
-
-let
-  version = "1.6.0";
-
-  main_src = fetchFromGitHub {
-    name   = "datasketches-postgresql";
-    owner  = "apache";
-    repo   = "datasketches-postgresql";
-    rev    = "refs/tags/${version}";
-    hash   = "sha256-sz94fIe7nyWhjiw8FAm6ZzVpB0sAK5YxUrtbaZt/guA=";
-  };
-
-  cpp_src = fetchFromGitHub {
-    name   = "datasketches-cpp";
-    owner  = "apache";
-    repo   = "datasketches-cpp";
-    rev    = "refs/tags/4.1.0";
-    hash   = "sha256-vPoFzRxOXlEAiiHH9M5S6255ahzaKsGNYS0cdHwrRYw=";
-  };
-in
-
-stdenv.mkDerivation {
-  pname = "apache_datasketches";
-  inherit version;
-
-  srcs = [ main_src cpp_src ];
-
-  sourceRoot = main_src.name;
-
-  buildInputs = [ postgresql boost182 ];
-
-  patchPhase = ''
-    runHook prePatch
-    cp -r ../${cpp_src.name} .
-    runHook postPatch
-  '';
-
-  installPhase = ''
-    runHook preInstall
-    install -D -m 644 ./datasketches.so -t $out/lib/
-    cat \
-      sql/datasketches_cpc_sketch.sql \
-      sql/datasketches_kll_float_sketch.sql \
-      sql/datasketches_kll_double_sketch.sql \
-      sql/datasketches_theta_sketch.sql \
-      sql/datasketches_frequent_strings_sketch.sql \
-      sql/datasketches_hll_sketch.sql \
-      sql/datasketches_aod_sketch.sql \
-      sql/datasketches_req_float_sketch.sql \
-      sql/datasketches_quantiles_double_sketch.sql \
-      > sql/datasketches--${version}.sql
-    install -D -m 644 ./datasketches.control -t $out/share/postgresql/extension
-    install -D -m 644 \
-      ./sql/datasketches--${version}.sql \
-      ./sql/datasketches--1.3.0--1.4.0.sql \
-      ./sql/datasketches--1.4.0--1.5.0.sql \
-      ./sql/datasketches--1.5.0--1.6.0.sql \
-      -t $out/share/postgresql/extension
-    runHook postInstall
-  '';
-
-  passthru.tests.apache_datasketches = nixosTests.apache_datasketches;
-
-  meta = {
-    description = "PostgreSQL extension providing approximate algorithms for distinct item counts, quantile estimation and frequent items detection";
-    longDescription = ''
-       apache_datasketches is an extension to support approximate algorithms on PostgreSQL. The implementation
-       is based on the Apache Datasketches CPP library, and provides support for HyperLogLog,
-       Compressed Probabilistic Counting, KLL, Frequent strings, and Theta sketches.
-    '';
-    homepage = "https://datasketches.apache.org/";
-    platforms = postgresql.meta.platforms;
-    license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ mmusnjak ];
-  };
-}
diff --git a/pkgs/servers/sql/postgresql/ext/citus.nix b/pkgs/servers/sql/postgresql/ext/citus.nix
deleted file mode 100644
index b5e8cfbeebcc..000000000000
--- a/pkgs/servers/sql/postgresql/ext/citus.nix
+++ /dev/null
@@ -1,52 +0,0 @@
-{ lib
-, stdenv
-, curl
-, fetchFromGitHub
-, lz4
-, postgresql
-}:
-
-stdenv.mkDerivation rec {
-  pname = "citus";
-  version = "12.1.2";
-
-  src = fetchFromGitHub {
-    owner = "citusdata";
-    repo = "citus";
-    rev = "v${version}";
-    hash = "sha256-0uYNMLAYigtGlDRvOEkQeC5i58QfXcdSVjTQwWVFX+8=";
-  };
-
-  buildInputs = [
-    curl
-    lz4
-    postgresql
-  ];
-
-  installPhase = ''
-    runHook preInstall
-
-    install -D -t $out/lib src/backend/columnar/citus_columnar${postgresql.dlSuffix}
-    install -D -t $out/share/postgresql/extension src/backend/columnar/build/sql/*.sql
-    install -D -t $out/share/postgresql/extension src/backend/columnar/*.control
-
-    install -D -t $out/lib src/backend/distributed/citus${postgresql.dlSuffix}
-    install -D -t $out/share/postgresql/extension src/backend/distributed/build/sql/*.sql
-    install -D -t $out/share/postgresql/extension src/backend/distributed/*.control
-
-    runHook postInstall
-  '';
-
-  meta = with lib; {
-    # "Our soft policy for Postgres version compatibilty is to support Citus'
-    # latest release with Postgres' 3 latest releases."
-    # https://www.citusdata.com/updates/v12-0/#deprecated_features
-    broken = versionOlder postgresql.version "14";
-    description = "Distributed PostgreSQL as an extension";
-    homepage = "https://www.citusdata.com/";
-    changelog = "https://github.com/citusdata/citus/blob/${src.rev}/CHANGELOG.md";
-    license = licenses.agpl3Only;
-    maintainers = with maintainers; [ marsam ];
-    inherit (postgresql.meta) platforms;
-  };
-}
diff --git a/pkgs/servers/sql/postgresql/ext/cstore_fdw.nix b/pkgs/servers/sql/postgresql/ext/cstore_fdw.nix
deleted file mode 100644
index c9f01190c912..000000000000
--- a/pkgs/servers/sql/postgresql/ext/cstore_fdw.nix
+++ /dev/null
@@ -1,33 +0,0 @@
-{ lib, stdenv, fetchFromGitHub, postgresql, protobufc }:
-
-stdenv.mkDerivation rec {
-  pname = "cstore_fdw";
-  version = "unstable-2022-03-08";
-
-  nativeBuildInputs = [ protobufc ];
-  buildInputs = [ postgresql ];
-
-  src = fetchFromGitHub {
-    owner  = "citusdata";
-    repo   = "cstore_fdw";
-    rev    = "90e22b62fbee6852529104fdd463f532cf7a3311";
-    sha256 = "sha256-02wcCqs8A5ZOZX080fgcNJTQrYQctnlwnA8+YPaRTZc=";
-  };
-
-  installPhase = ''
-    mkdir -p $out/{lib,share/postgresql/extension}
-
-    cp *.so      $out/lib
-    cp *.sql     $out/share/postgresql/extension
-    cp *.control $out/share/postgresql/extension
-  '';
-
-  meta = with lib; {
-    broken      = versionAtLeast postgresql.version "14";
-    description = "Columnar storage for PostgreSQL";
-    homepage    = "https://github.com/citusdata/cstore_fdw";
-    maintainers = with maintainers; [ thoughtpolice ];
-    platforms   = postgresql.meta.platforms;
-    license     = licenses.asl20;
-  };
-}
diff --git a/pkgs/servers/sql/postgresql/ext/default.nix b/pkgs/servers/sql/postgresql/ext/default.nix
new file mode 100644
index 000000000000..eabcb0613c0d
--- /dev/null
+++ b/pkgs/servers/sql/postgresql/ext/default.nix
@@ -0,0 +1,107 @@
+self: super: {
+
+    age = super.callPackage ./ext/age.nix { };
+
+    anonymizer = super.callPackage ./ext/anonymizer.nix { };
+
+    apache_datasketches = super.callPackage ./ext/apache_datasketches.nix { };
+
+    citus = super.callPackage ./ext/citus.nix { };
+
+    h3-pg = super.callPackage ./ext/h3-pg.nix { };
+
+    hypopg = super.callPackage ./ext/hypopg.nix { };
+
+    jsonb_deep_sum = super.callPackage ./ext/jsonb_deep_sum.nix { };
+
+    lantern = super.callPackage ./ext/lantern.nix { };
+
+    periods = super.callPackage ./ext/periods.nix { };
+
+    postgis = super.callPackage ./ext/postgis.nix { };
+
+    pg_auto_failover = super.callPackage ./ext/pg_auto_failover.nix { };
+
+    pg_bigm = super.callPackage ./ext/pg_bigm.nix { };
+
+    pg_ed25519 = super.callPackage ./ext/pg_ed25519.nix { };
+
+    pg_embedding = super.callPackage ./ext/pg_embedding.nix { };
+
+    pg_hint_plan = super.callPackage ./ext/pg_hint_plan.nix { };
+
+    pg_ivm = super.callPackage ./ext/pg_ivm.nix { };
+
+    pg_rational = super.callPackage ./ext/pg_rational.nix { };
+
+    pg_repack = super.callPackage ./ext/pg_repack.nix { };
+
+    pg_similarity = super.callPackage ./ext/pg_similarity.nix { };
+
+    pgaudit = super.callPackage ./ext/pgaudit.nix { };
+
+    pgroonga = super.callPackage ./ext/pgroonga.nix { };
+
+    pgsodium = super.callPackage ./ext/pgsodium.nix { };
+
+    pgsql-http = super.callPackage ./ext/pgsql-http.nix { };
+
+    pgvecto-rs = super.callPackage ./ext/pgvecto-rs { };
+
+    pgvector = super.callPackage ./ext/pgvector.nix { };
+
+    plpgsql_check = super.callPackage ./ext/plpgsql_check.nix { };
+
+    plr = super.callPackage ./ext/plr.nix { };
+
+    plv8 = super.callPackage ./ext/plv8 { };
+
+    pgjwt = super.callPackage ./ext/pgjwt.nix { };
+
+    cstore_fdw = super.callPackage ./ext/cstore_fdw.nix { };
+
+    pg_hll = super.callPackage ./ext/pg_hll.nix { };
+
+    pg_cron = super.callPackage ./ext/pg_cron.nix { };
+
+    pg_topn = super.callPackage ./ext/pg_topn.nix { };
+
+    pg_net = super.callPackage ./ext/pg_net.nix { };
+
+    pgtap = super.callPackage ./ext/pgtap.nix { };
+
+    smlar = super.callPackage ./ext/smlar.nix { };
+
+    temporal_tables = super.callPackage ./ext/temporal_tables.nix { };
+
+    timescaledb = super.callPackage ./ext/timescaledb.nix { };
+    timescaledb-apache = super.callPackage ./ext/timescaledb.nix { enableUnfree = false; };
+
+    timescaledb_toolkit = super.callPackage ./ext/timescaledb_toolkit.nix { };
+
+    tsearch_extras = super.callPackage ./ext/tsearch_extras.nix { };
+
+    tds_fdw = super.callPackage ./ext/tds_fdw.nix { };
+
+    pgrouting = super.callPackage ./ext/pgrouting.nix { };
+
+    pg_partman = super.callPackage ./ext/pg_partman.nix { };
+
+    pg_relusage = super.callPackage ./ext/pg_relusage.nix { };
+
+    pg_safeupdate = super.callPackage ./ext/pg_safeupdate.nix { };
+
+    pg_squeeze = super.callPackage ./ext/pg_squeeze.nix { };
+
+    pg_uuidv7 = super.callPackage ./ext/pg_uuidv7.nix { };
+
+    promscale_extension = super.callPackage ./ext/promscale_extension.nix { };
+
+    repmgr = super.callPackage ./ext/repmgr.nix { };
+
+    rum = super.callPackage ./ext/rum.nix { };
+
+    tsja = super.callPackage ./ext/tsja.nix { };
+
+    wal2json = super.callPackage ./ext/wal2json.nix { };
+}
diff --git a/pkgs/servers/sql/postgresql/ext/ext/age.nix b/pkgs/servers/sql/postgresql/ext/ext/age.nix
new file mode 100644
index 000000000000..fb5d84992582
--- /dev/null
+++ b/pkgs/servers/sql/postgresql/ext/ext/age.nix
@@ -0,0 +1,75 @@
+{ lib, stdenv, bison, fetchFromGitHub, flex, perl, postgresql }:
+
+let
+  hashes = {
+    "16" = "sha256-sXh/vmGyYj00ALfFVdeql2DZ6nCJQDNKyNgzlOZnPAw=";
+    "15" = "sha256-webZWgWZGnSoXwTpk816tjbtHV1UIlXkogpBDAEL4gM=";
+    "14" = "sha256-jZXhcYBubpjIJ8M5JHXKV5f6VK/2BkypH3P7nLxZz3E=";
+    "13" = "sha256-HR6nnWt/V2a0rD5eHHUsFIZ1y7lmvLz36URt9pPJnCw=";
+    "12" = "sha256-JFNk17ESsIt20dwXrfBkQ5E6DbZzN/Q9eS6+WjCXGd4=";
+  };
+in
+stdenv.mkDerivation rec {
+  pname = "age";
+  version = "1.5.0-rc0";
+
+  src = fetchFromGitHub {
+    owner = "apache";
+    repo = "age";
+    rev = "PG${lib.versions.major postgresql.version}/v${builtins.replaceStrings ["."] ["_"] version}";
+    hash = hashes.${lib.versions.major postgresql.version} or (throw "Source for Age is not available for ${postgresql.version}");
+  };
+
+  buildInputs = [ postgresql ];
+
+  makeFlags = [
+    "BISON=${bison}/bin/bison"
+    "FLEX=${flex}/bin/flex"
+    "PERL=${perl}/bin/perl"
+  ];
+
+  installPhase = ''
+    install -D -t $out/lib *${postgresql.dlSuffix}
+    install -D -t $out/share/postgresql/extension *.sql
+    install -D -t $out/share/postgresql/extension *.control
+  '';
+
+  passthru.tests = stdenv.mkDerivation {
+    inherit version src;
+
+    pname = "age-regression";
+
+    dontConfigure = true;
+
+    buildPhase = let
+      postgresqlAge = postgresql.withPackages (ps: [ ps.age ]);
+    in ''
+      # The regression tests need to be run in the order specified in the Makefile.
+      echo -e "include Makefile\nfiles:\n\t@echo \$(REGRESS)" > Makefile.regress
+      REGRESS_TESTS=$(make -f Makefile.regress files)
+
+      ${postgresql}/lib/pgxs/src/test/regress/pg_regress \
+        --inputdir=./ \
+        --bindir='${postgresqlAge}/bin' \
+        --encoding=UTF-8 \
+        --load-extension=age \
+        --inputdir=./regress --outputdir=./regress --temp-instance=./regress/instance \
+        --port=61958 --dbname=contrib_regression \
+        $REGRESS_TESTS
+    '';
+
+    installPhase = ''
+      touch $out
+    '';
+  };
+
+  meta = with lib; {
+    broken = !builtins.elem (versions.major postgresql.version) (builtins.attrNames hashes);
+    description = "A graph database extension for PostgreSQL";
+    homepage = "https://age.apache.org/";
+    changelog = "https://github.com/apache/age/raw/v${src.rev}/RELEASE";
+    maintainers = with maintainers; [ ];
+    platforms = postgresql.meta.platforms;
+    license = licenses.asl20;
+  };
+}
diff --git a/pkgs/servers/sql/postgresql/ext/ext/apache_datasketches.nix b/pkgs/servers/sql/postgresql/ext/ext/apache_datasketches.nix
new file mode 100644
index 000000000000..e146ec04175e
--- /dev/null
+++ b/pkgs/servers/sql/postgresql/ext/ext/apache_datasketches.nix
@@ -0,0 +1,77 @@
+{ stdenv, lib, fetchFromGitHub, postgresql, boost182, nixosTests }:
+
+let
+  version = "1.6.0";
+
+  main_src = fetchFromGitHub {
+    name   = "datasketches-postgresql";
+    owner  = "apache";
+    repo   = "datasketches-postgresql";
+    rev    = "refs/tags/${version}";
+    hash   = "sha256-sz94fIe7nyWhjiw8FAm6ZzVpB0sAK5YxUrtbaZt/guA=";
+  };
+
+  cpp_src = fetchFromGitHub {
+    name   = "datasketches-cpp";
+    owner  = "apache";
+    repo   = "datasketches-cpp";
+    rev    = "refs/tags/4.1.0";
+    hash   = "sha256-vPoFzRxOXlEAiiHH9M5S6255ahzaKsGNYS0cdHwrRYw=";
+  };
+in
+
+stdenv.mkDerivation {
+  pname = "apache_datasketches";
+  inherit version;
+
+  srcs = [ main_src cpp_src ];
+
+  sourceRoot = main_src.name;
+
+  buildInputs = [ postgresql boost182 ];
+
+  patchPhase = ''
+    runHook prePatch
+    cp -r ../${cpp_src.name} .
+    runHook postPatch
+  '';
+
+  installPhase = ''
+    runHook preInstall
+    install -D -m 644 ./datasketches.so -t $out/lib/
+    cat \
+      sql/datasketches_cpc_sketch.sql \
+      sql/datasketches_kll_float_sketch.sql \
+      sql/datasketches_kll_double_sketch.sql \
+      sql/datasketches_theta_sketch.sql \
+      sql/datasketches_frequent_strings_sketch.sql \
+      sql/datasketches_hll_sketch.sql \
+      sql/datasketches_aod_sketch.sql \
+      sql/datasketches_req_float_sketch.sql \
+      sql/datasketches_quantiles_double_sketch.sql \
+      > sql/datasketches--${version}.sql
+    install -D -m 644 ./datasketches.control -t $out/share/postgresql/extension
+    install -D -m 644 \
+      ./sql/datasketches--${version}.sql \
+      ./sql/datasketches--1.3.0--1.4.0.sql \
+      ./sql/datasketches--1.4.0--1.5.0.sql \
+      ./sql/datasketches--1.5.0--1.6.0.sql \
+      -t $out/share/postgresql/extension
+    runHook postInstall
+  '';
+
+  passthru.tests.apache_datasketches = nixosTests.apache_datasketches;
+
+  meta = {
+    description = "PostgreSQL extension providing approximate algorithms for distinct item counts, quantile estimation and frequent items detection";
+    longDescription = ''
+       apache_datasketches is an extension to support approximate algorithms on PostgreSQL. The implementation
+       is based on the Apache Datasketches CPP library, and provides support for HyperLogLog,
+       Compressed Probabilistic Counting, KLL, Frequent strings, and Theta sketches.
+    '';
+    homepage = "https://datasketches.apache.org/";
+    platforms = postgresql.meta.platforms;
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ mmusnjak ];
+  };
+}
diff --git a/pkgs/servers/sql/postgresql/ext/ext/citus.nix b/pkgs/servers/sql/postgresql/ext/ext/citus.nix
new file mode 100644
index 000000000000..b5e8cfbeebcc
--- /dev/null
+++ b/pkgs/servers/sql/postgresql/ext/ext/citus.nix
@@ -0,0 +1,52 @@
+{ lib
+, stdenv
+, curl
+, fetchFromGitHub
+, lz4
+, postgresql
+}:
+
+stdenv.mkDerivation rec {
+  pname = "citus";
+  version = "12.1.2";
+
+  src = fetchFromGitHub {
+    owner = "citusdata";
+    repo = "citus";
+    rev = "v${version}";
+    hash = "sha256-0uYNMLAYigtGlDRvOEkQeC5i58QfXcdSVjTQwWVFX+8=";
+  };
+
+  buildInputs = [
+    curl
+    lz4
+    postgresql
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    install -D -t $out/lib src/backend/columnar/citus_columnar${postgresql.dlSuffix}
+    install -D -t $out/share/postgresql/extension src/backend/columnar/build/sql/*.sql
+    install -D -t $out/share/postgresql/extension src/backend/columnar/*.control
+
+    install -D -t $out/lib src/backend/distributed/citus${postgresql.dlSuffix}
+    install -D -t $out/share/postgresql/extension src/backend/distributed/build/sql/*.sql
+    install -D -t $out/share/postgresql/extension src/backend/distributed/*.control
+
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    # "Our soft policy for Postgres version compatibilty is to support Citus'
+    # latest release with Postgres' 3 latest releases."
+    # https://www.citusdata.com/updates/v12-0/#deprecated_features
+    broken = versionOlder postgresql.version "14";
+    description = "Distributed PostgreSQL as an extension";
+    homepage = "https://www.citusdata.com/";
+    changelog = "https://github.com/citusdata/citus/blob/${src.rev}/CHANGELOG.md";
+    license = licenses.agpl3Only;
+    maintainers = with maintainers; [ marsam ];
+    inherit (postgresql.meta) platforms;
+  };
+}
diff --git a/pkgs/servers/sql/postgresql/ext/ext/cstore_fdw.nix b/pkgs/servers/sql/postgresql/ext/ext/cstore_fdw.nix
new file mode 100644
index 000000000000..c9f01190c912
--- /dev/null
+++ b/pkgs/servers/sql/postgresql/ext/ext/cstore_fdw.nix
@@ -0,0 +1,33 @@
+{ lib, stdenv, fetchFromGitHub, postgresql, protobufc }:
+
+stdenv.mkDerivation rec {
+  pname = "cstore_fdw";
+  version = "unstable-2022-03-08";
+
+  nativeBuildInputs = [ protobufc ];
+  buildInputs = [ postgresql ];
+
+  src = fetchFromGitHub {
+    owner  = "citusdata";
+    repo   = "cstore_fdw";
+    rev    = "90e22b62fbee6852529104fdd463f532cf7a3311";
+    sha256 = "sha256-02wcCqs8A5ZOZX080fgcNJTQrYQctnlwnA8+YPaRTZc=";
+  };
+
+  installPhase = ''
+    mkdir -p $out/{lib,share/postgresql/extension}
+
+    cp *.so      $out/lib
+    cp *.sql     $out/share/postgresql/extension
+    cp *.control $out/share/postgresql/extension
+  '';
+
+  meta = with lib; {
+    broken      = versionAtLeast postgresql.version "14";
+    description = "Columnar storage for PostgreSQL";
+    homepage    = "https://github.com/citusdata/cstore_fdw";
+    maintainers = with maintainers; [ thoughtpolice ];
+    platforms   = postgresql.meta.platforms;
+    license     = licenses.asl20;
+  };
+}
diff --git a/pkgs/servers/sql/postgresql/ext/ext/h3-pg.nix b/pkgs/servers/sql/postgresql/ext/ext/h3-pg.nix
new file mode 100644
index 000000000000..91437de34585
--- /dev/null
+++ b/pkgs/servers/sql/postgresql/ext/ext/h3-pg.nix
@@ -0,0 +1,76 @@
+{ lib
+, stdenv
+, cmake
+, fetchFromGitHub
+, h3_4
+, postgresql
+, postgresqlTestHook
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "h3-pg";
+  version = "4.1.3";
+
+  src = fetchFromGitHub {
+    owner = "zachasme";
+    repo = "h3-pg";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-nkaDZ+JuMtsGUJVx70DD2coLrmc/T8/cNov7pfNF1Eg=";
+  };
+
+  postPatch = ''
+    substituteInPlace CMakeLists.txt \
+      --replace "add_subdirectory(cmake/h3)" "include_directories(${lib.getDev h3_4}/include/h3)"
+  '' + lib.optionalString stdenv.isDarwin ''
+    substituteInPlace cmake/AddPostgreSQLExtension.cmake \
+      --replace "INTERPROCEDURAL_OPTIMIZATION TRUE" ""
+  '';
+
+  nativeBuildInputs = [
+    cmake
+  ];
+
+  buildInputs = [
+    h3_4
+    postgresql
+  ];
+
+  installPhase = ''
+    install -D -t $out/lib h3/h3.so
+    install -D -t $out/share/postgresql/extension h3/h3-*.sql h3/h3.control
+    install -D -t $out/lib h3_postgis/h3_postgis.so
+    install -D -t $out/share/postgresql/extension h3_postgis/h3_postgis-*.sql h3_postgis/h3_postgis.control
+  '';
+
+  passthru.tests.extension = stdenv.mkDerivation {
+    name = "h3-pg-test";
+    dontUnpack = true;
+    doCheck = true;
+    buildInputs = [ postgresqlTestHook ];
+    nativeCheckInputs = [ (postgresql.withPackages (ps: [ ps.h3-pg ps.postgis ])) ];
+    postgresqlTestUserOptions = "LOGIN SUPERUSER";
+    passAsFile = [ "sql" ];
+    sql = ''
+      CREATE EXTENSION h3;
+      CREATE EXTENSION h3_postgis CASCADE;
+
+      SELECT h3_lat_lng_to_cell(POINT('37.3615593,-122.0553238'), 5);
+      SELECT ST_NPoints(h3_cell_to_boundary_geometry('8a63a9a99047fff'));
+    '';
+    failureHook = "postgresqlStop";
+    checkPhase = ''
+      runHook preCheck
+      psql -a -v ON_ERROR_STOP=1 -f $sqlPath
+      runHook postCheck
+    '';
+    installPhase = "touch $out";
+  };
+
+  meta = with lib; {
+    description = "PostgreSQL bindings for H3, a hierarchical hexagonal geospatial indexing system";
+    homepage = "https://github.com/zachasme/h3-pg";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ marsam ];
+    inherit (postgresql.meta) platforms;
+  };
+})
diff --git a/pkgs/servers/sql/postgresql/ext/ext/hypopg.nix b/pkgs/servers/sql/postgresql/ext/ext/hypopg.nix
new file mode 100644
index 000000000000..62f2e9263e76
--- /dev/null
+++ b/pkgs/servers/sql/postgresql/ext/ext/hypopg.nix
@@ -0,0 +1,29 @@
+{ lib, stdenv, fetchFromGitHub, postgresql }:
+
+stdenv.mkDerivation rec {
+  pname = "hypopg";
+  version = "1.4.0";
+
+  src = fetchFromGitHub {
+    owner = "HypoPG";
+    repo = "hypopg";
+    rev = version;
+    hash = "sha256-YzQnkQi9BlDryUySnWHWeTanhgfVUXjHjOqj+nQucCY=";
+  };
+
+  buildInputs = [ postgresql ];
+
+  installPhase = ''
+    install -D -t $out/lib *${postgresql.dlSuffix}
+    install -D -t $out/share/postgresql/extension *.control
+    install -D -t $out/share/postgresql/extension *.sql
+  '';
+
+  meta = with lib; {
+    description = "Hypothetical Indexes for PostgreSQL";
+    homepage = "https://hypopg.readthedocs.io";
+    license = licenses.postgresql;
+    platforms = postgresql.meta.platforms;
+    maintainers = with maintainers; [ bbigras ];
+  };
+}
diff --git a/pkgs/servers/sql/postgresql/ext/ext/jsonb_deep_sum.nix b/pkgs/servers/sql/postgresql/ext/ext/jsonb_deep_sum.nix
new file mode 100644
index 000000000000..092212aa3de0
--- /dev/null
+++ b/pkgs/servers/sql/postgresql/ext/ext/jsonb_deep_sum.nix
@@ -0,0 +1,31 @@
+{ lib, stdenv, fetchFromGitHub, postgresql }:
+
+stdenv.mkDerivation rec {
+  pname = "jsonb_deep_sum";
+  version = "unstable-2021-12-24";
+
+  src = fetchFromGitHub {
+    owner = "furstenheim";
+    repo = "jsonb_deep_sum";
+    rev = "d9c69aa6b7da860e5522a9426467e67cb787980c";
+    sha256 = "sha256-W1wNILAwTAjFPezq+grdRMA59KEnMZDz69n9xQUqdc0=";
+  };
+
+  buildInputs = [ postgresql ];
+
+  installPhase = ''
+    mkdir -p $out/{lib,share/postgresql/extension}
+
+    cp *${postgresql.dlSuffix} $out/lib
+    cp *.sql     $out/share/postgresql/extension
+    cp *.control $out/share/postgresql/extension
+  '';
+
+  meta = with lib; {
+    description = "PostgreSQL extension to easily add jsonb numeric";
+    homepage = "https://github.com/furstenheim/jsonb_deep_sum";
+    maintainers = with maintainers; [ _1000101 ];
+    platforms = postgresql.meta.platforms;
+    license = licenses.mit;
+  };
+}
diff --git a/pkgs/servers/sql/postgresql/ext/ext/lantern.nix b/pkgs/servers/sql/postgresql/ext/ext/lantern.nix
new file mode 100644
index 000000000000..bd5f1098f8d6
--- /dev/null
+++ b/pkgs/servers/sql/postgresql/ext/ext/lantern.nix
@@ -0,0 +1,79 @@
+{ lib
+, stdenv
+, cmake
+, fetchFromGitHub
+, postgresql
+, postgresqlTestHook
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "lantern";
+  version = "0.2.1";
+
+  src = fetchFromGitHub {
+    owner = "lanterndata";
+    repo = "lantern";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-UP3txEBBJV/iOOBDVpRCrsoiAp6QEOHTomlLmbeTQdU=";
+    fetchSubmodules = true;
+  };
+
+  nativeBuildInputs = [
+    cmake
+  ];
+
+  buildInputs = [
+    postgresql
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    install -D -t $out/lib lantern${postgresql.dlSuffix}
+    install -D -t $out/share/postgresql/extension lantern-*.sql
+    install -D -t $out/share/postgresql/extension lantern.control
+
+    runHook postInstall
+  '';
+
+  cmakeFlags = [
+    "-DBUILD_FOR_DISTRIBUTING=ON"
+  ];
+
+  passthru.tests.extension = stdenv.mkDerivation {
+    name = "lantern-pg-test";
+    dontUnpack = true;
+    doCheck = true;
+    buildInputs = [ postgresqlTestHook ];
+    nativeCheckInputs = [ (postgresql.withPackages (_: [ finalAttrs.finalPackage ])) ];
+    postgresqlTestUserOptions = "LOGIN SUPERUSER";
+    passAsFile = [ "sql" ];
+    sql = ''
+      CREATE EXTENSION lantern;
+
+      CREATE TABLE small_world (id integer, vector real[3]);
+      INSERT INTO small_world (id, vector) VALUES (0, '{0,0,0}'), (1, '{0,0,1}');
+
+      CREATE INDEX ON small_world USING hnsw (vector dist_l2sq_ops)
+      WITH (M=2, ef_construction=10, ef=4, dim=3);
+    '';
+    failureHook = "postgresqlStop";
+    checkPhase = ''
+      runHook preCheck
+      psql -a -v ON_ERROR_STOP=1 -f $sqlPath
+      runHook postCheck
+    '';
+    installPhase = "touch $out";
+  };
+
+  meta = with lib; {
+    description = "PostgreSQL vector database extension for building AI applications";
+    homepage = "https://lantern.dev/";
+    changelog = "https://github.com/lanterndata/lantern/blob/${finalAttrs.src.rev}/CHANGELOG.md";
+    license = licenses.bsl11;
+    maintainers = [ maintainers.marsam ];
+    platforms = postgresql.meta.platforms;
+    # error: use of undeclared identifier 'aligned_alloc'
+    broken = stdenv.isDarwin && lib.versionOlder stdenv.hostPlatform.darwinMinVersion "10.13";
+  };
+})
diff --git a/pkgs/servers/sql/postgresql/ext/ext/periods.nix b/pkgs/servers/sql/postgresql/ext/ext/periods.nix
new file mode 100644
index 000000000000..422d6ddaf2b3
--- /dev/null
+++ b/pkgs/servers/sql/postgresql/ext/ext/periods.nix
@@ -0,0 +1,29 @@
+{ lib, stdenv, fetchFromGitHub, postgresql }:
+
+stdenv.mkDerivation rec {
+  pname = "periods";
+  version = "1.2.2";
+
+  src = fetchFromGitHub {
+    owner = "xocolatl";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "sha256-ezt+MtDqPM8OmJCD6oQTS644l+XHZoxuivq0PUIXOY8=";
+  };
+
+  buildInputs = [ postgresql ];
+
+  installPhase = ''
+    install -D -t $out/lib *${postgresql.dlSuffix}
+    install -D -t $out/share/postgresql/extension *.sql
+    install -D -t $out/share/postgresql/extension *.control
+  '';
+
+  meta = with lib; {
+    description = "PostgreSQL extension implementing SQL standard functionality for PERIODs and SYSTEM VERSIONING";
+    homepage = "https://github.com/xocolatl/periods";
+    maintainers = with maintainers; [ ivan ];
+    platforms = postgresql.meta.platforms;
+    license = licenses.postgresql;
+  };
+}
diff --git a/pkgs/servers/sql/postgresql/ext/ext/pg_auto_failover.nix b/pkgs/servers/sql/postgresql/ext/ext/pg_auto_failover.nix
new file mode 100644
index 000000000000..ad3c6895b2ae
--- /dev/null
+++ b/pkgs/servers/sql/postgresql/ext/ext/pg_auto_failover.nix
@@ -0,0 +1,31 @@
+{ lib, stdenv, fetchFromGitHub, postgresql, openssl, zlib, readline, libkrb5, libxcrypt }:
+
+stdenv.mkDerivation rec {
+  pname = "pg_auto_failover";
+  version = "2.1";
+
+  src = fetchFromGitHub {
+    owner = "citusdata";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "sha256-OIWykfFbVskrkPG/zSmZtZjc+W956KSfIzK7f5QOqpI=";
+  };
+
+  buildInputs = postgresql.buildInputs ++ [ postgresql ];
+
+  installPhase = ''
+    install -D -t $out/bin src/bin/pg_autoctl/pg_autoctl
+    install -D -t $out/lib src/monitor/pgautofailover.so
+    install -D -t $out/share/postgresql/extension src/monitor/*.sql
+    install -D -t $out/share/postgresql/extension src/monitor/pgautofailover.control
+  '';
+
+  meta = with lib; {
+    description = "PostgreSQL extension and service for automated failover and high-availability";
+    homepage = "https://github.com/citusdata/pg_auto_failover";
+    changelog = "https://github.com/citusdata/pg_auto_failover/blob/v${version}/CHANGELOG.md";
+    maintainers = [ maintainers.marsam ];
+    platforms = postgresql.meta.platforms;
+    license = licenses.postgresql;
+  };
+}
diff --git a/pkgs/servers/sql/postgresql/ext/ext/pg_bigm.nix b/pkgs/servers/sql/postgresql/ext/ext/pg_bigm.nix
new file mode 100644
index 000000000000..dcd23a0949bb
--- /dev/null
+++ b/pkgs/servers/sql/postgresql/ext/ext/pg_bigm.nix
@@ -0,0 +1,39 @@
+{ lib, stdenv, fetchFromGitHub, fetchpatch, postgresql }:
+
+stdenv.mkDerivation rec {
+  pname = "pg_bigm";
+  version = "1.2-20200228";
+
+  src = fetchFromGitHub {
+    owner = "pgbigm";
+    repo = "pg_bigm";
+    rev = "v${version}";
+    hash = "sha256-3lspEglVWzEUTiRIWqW0DpQe8gDn9R/RxsWuI9znYc8=";
+  };
+
+  patches = [
+    # Fix compatiblity with PostgreSQL 16. Remove with the next release.
+    (fetchpatch {
+      url = "https://github.com/pgbigm/pg_bigm/commit/2a9d783c52a1d7a2eb414da6f091f6035da76edf.patch";
+      hash = "sha256-LuMpSUPnT8cPChQfA9sJEKP4aGpsbN5crfTKLnDzMN8=";
+    })
+  ];
+
+  buildInputs = [ postgresql ];
+
+  makeFlags = [ "USE_PGXS=1" ];
+
+  installPhase = ''
+    install -D -t $out/lib pg_bigm${postgresql.dlSuffix}
+    install -D -t $out/share/postgresql/extension *.sql
+    install -D -t $out/share/postgresql/extension *.control
+  '';
+
+  meta = with lib; {
+    description = "Text similarity measurement and index searching based on bigrams";
+    homepage = "https://pgbigm.osdn.jp/";
+    maintainers = [ maintainers.marsam ];
+    platforms = postgresql.meta.platforms;
+    license = licenses.postgresql;
+  };
+}
diff --git a/pkgs/servers/sql/postgresql/ext/ext/pg_cron.nix b/pkgs/servers/sql/postgresql/ext/ext/pg_cron.nix
new file mode 100644
index 000000000000..02c6e6435ae7
--- /dev/null
+++ b/pkgs/servers/sql/postgresql/ext/ext/pg_cron.nix
@@ -0,0 +1,32 @@
+{ lib, stdenv, fetchFromGitHub, postgresql }:
+
+stdenv.mkDerivation rec {
+  pname = "pg_cron";
+  version = "1.6.2";
+
+  buildInputs = [ postgresql ];
+
+  src = fetchFromGitHub {
+    owner  = "citusdata";
+    repo   = pname;
+    rev    = "v${version}";
+    hash   = "sha256-/dD1gX0+RRsBFIjSV9TVk+ppPw0Jrzssl+rRZ2qAp4w=";
+  };
+
+  installPhase = ''
+    mkdir -p $out/{lib,share/postgresql/extension}
+
+    cp *${postgresql.dlSuffix} $out/lib
+    cp *.sql     $out/share/postgresql/extension
+    cp *.control $out/share/postgresql/extension
+  '';
+
+  meta = with lib; {
+    description = "Run Cron jobs through PostgreSQL";
+    homepage    = "https://github.com/citusdata/pg_cron";
+    changelog   = "https://github.com/citusdata/pg_cron/raw/v${version}/CHANGELOG.md";
+    maintainers = with maintainers; [ thoughtpolice ];
+    platforms   = postgresql.meta.platforms;
+    license     = licenses.postgresql;
+  };
+}
diff --git a/pkgs/servers/sql/postgresql/ext/ext/pg_ed25519.nix b/pkgs/servers/sql/postgresql/ext/ext/pg_ed25519.nix
new file mode 100644
index 000000000000..010f8f819da9
--- /dev/null
+++ b/pkgs/servers/sql/postgresql/ext/ext/pg_ed25519.nix
@@ -0,0 +1,32 @@
+{ lib, stdenv, fetchFromGitLab, postgresql }:
+
+stdenv.mkDerivation rec {
+  pname = "pg_ed25519";
+  version = "0.2";
+  src = fetchFromGitLab {
+    owner = "dwagin";
+    repo = "pg_ed25519";
+    rev = version;
+    sha256 = "16w3qx3wj81bzfhydl2pjhn8b1jak6h7ja9wq1kc626g0siggqi0";
+  };
+
+  buildInputs = [ postgresql ];
+
+  installPhase = ''
+    mkdir -p $out/bin    # For buildEnv to setup proper symlinks. See #22653
+    mkdir -p $out/{lib,share/postgresql/extension}
+
+    cp *.so      $out/lib
+    cp *.sql     $out/share/postgresql/extension
+    cp *.control $out/share/postgresql/extension
+  '';
+
+  meta = with lib; {
+    description = "PostgreSQL extension for signing and verifying ed25519 signatures";
+    homepage = "https://gitlab.com/dwagin/pg_ed25519";
+    maintainers = [ maintainers.renzo ];
+    platforms = postgresql.meta.platforms;
+    license = licenses.mit;
+  };
+}
+
diff --git a/pkgs/servers/sql/postgresql/ext/ext/pg_embedding.nix b/pkgs/servers/sql/postgresql/ext/ext/pg_embedding.nix
new file mode 100644
index 000000000000..e858d6f0c5d0
--- /dev/null
+++ b/pkgs/servers/sql/postgresql/ext/ext/pg_embedding.nix
@@ -0,0 +1,29 @@
+{ lib, stdenv, fetchFromGitHub, postgresql }:
+
+stdenv.mkDerivation rec {
+  pname = "pg_embedding";
+  version = "0.3.6";
+
+  src = fetchFromGitHub {
+    owner = "neondatabase";
+    repo = pname;
+    rev = version;
+    hash = "sha256-NTBxsQB8mR7e/CWwkCEyDiYhi3Nxl/aKgRBwqc0THcI=";
+  };
+
+  buildInputs = [ postgresql ];
+
+  installPhase = ''
+    install -D -t $out/lib *.so
+    install -D -t $out/share/postgresql/extension *.sql
+    install -D -t $out/share/postgresql/extension *.control
+  '';
+
+  meta = with lib; {
+    description = "PostgreSQL extension implementing the HNSW algorithm for vector similarity search";
+    homepage = "https://github.com/neondatabase/pg_embedding";
+    maintainers = with maintainers; [ ivan ];
+    platforms = postgresql.meta.platforms;
+    license = licenses.asl20;
+  };
+}
diff --git a/pkgs/servers/sql/postgresql/ext/ext/pg_hint_plan.nix b/pkgs/servers/sql/postgresql/ext/ext/pg_hint_plan.nix
new file mode 100644
index 000000000000..afc5b9fe6506
--- /dev/null
+++ b/pkgs/servers/sql/postgresql/ext/ext/pg_hint_plan.nix
@@ -0,0 +1,58 @@
+{ lib, stdenv, fetchFromGitHub, postgresql }:
+
+let
+  source = {
+    "16" = {
+      version = "1.6.0";
+      hash = "sha256-lg7N0QblluTgtNo1tGZjirNJSyQXtcAEs9Jqd3zx0Sg=";
+    };
+    "15" = {
+      version = "1.5.1";
+      hash = "sha256-o8Hepf/Mc1ClRTLZ6PBdqU4jSdlz+ijVgl2vJKmIc6M=";
+    };
+    "14" = {
+      version = "1.4.2";
+      hash = "sha256-nGyKcNY57RdQdZKSaBPk2/YbT0Annz1ZevH0lKswdhA=";
+    };
+    "13" = {
+      version = "1.3.9";
+      hash = "sha256-KGcHDwk8CgNHPZARfLBfS8r7TRCP9LPjT+m4fNSnnW0=";
+    };
+    "12" = {
+      version = "1.3.9";
+      hash = "sha256-64/dlm6e4flCxMQ8efsxfKSlja+Tko0zsghTgLatN+Y=";
+    };
+  }.${lib.versions.major postgresql.version} or (throw "Source for pg_hint_plan is not available for ${postgresql.version}");
+in
+stdenv.mkDerivation {
+  pname = "pg_hint_plan";
+  inherit (source) version;
+
+  src = fetchFromGitHub {
+    owner = "ossc-db";
+    repo = "pg_hint_plan";
+    rev = "REL${lib.versions.major postgresql.version}_${builtins.replaceStrings ["."] ["_"] source.version}";
+    inherit (source) hash;
+  };
+
+  postPatch = lib.optionalString (lib.versionOlder postgresql.version "14") ''
+    # https://github.com/ossc-db/pg_hint_plan/commit/e9e564ad59b8bd4a03e0f13b95b5122712e573e6
+    substituteInPlace Makefile --replace "LDFLAGS+=-Wl,--build-id" ""
+  '';
+
+  buildInputs = [ postgresql ];
+
+  installPhase = ''
+    install -D -t $out/lib pg_hint_plan${postgresql.dlSuffix}
+    install -D -t $out/share/postgresql/extension *.sql
+    install -D -t $out/share/postgresql/extension *.control
+  '';
+
+  meta = with lib; {
+    description = "Extension to tweak PostgreSQL execution plans using so-called 'hints' in SQL comments";
+    homepage = "https://github.com/ossc-db/pg_hint_plan";
+    maintainers = with maintainers; [ _1000101 ];
+    platforms = postgresql.meta.platforms;
+    license = licenses.bsd3;
+  };
+}
diff --git a/pkgs/servers/sql/postgresql/ext/ext/pg_hll.nix b/pkgs/servers/sql/postgresql/ext/ext/pg_hll.nix
new file mode 100644
index 000000000000..a60601aef569
--- /dev/null
+++ b/pkgs/servers/sql/postgresql/ext/ext/pg_hll.nix
@@ -0,0 +1,30 @@
+{ lib, stdenv, fetchFromGitHub, postgresql }:
+
+stdenv.mkDerivation rec {
+  pname = "pg_hll";
+  version = "2.18";
+
+  buildInputs = [ postgresql ];
+
+  src = fetchFromGitHub {
+    owner  = "citusdata";
+    repo   = "postgresql-hll";
+    rev    = "refs/tags/v${version}";
+    hash   = "sha256-Latdxph1Ura8yKEokEjalJ+/GY+pAKOT3GXjuLprj6c=";
+  };
+
+  installPhase = ''
+    install -D -t $out/lib hll${postgresql.dlSuffix}
+    install -D -t $out/share/postgresql/extension *.sql
+    install -D -t $out/share/postgresql/extension *.control
+ '';
+
+  meta = with lib; {
+    description = "HyperLogLog for PostgreSQL";
+    homepage    = "https://github.com/citusdata/postgresql-hll";
+    changelog   = "https://github.com/citusdata/postgresql-hll/blob/v${version}/CHANGELOG.md";
+    maintainers = with maintainers; [ thoughtpolice ];
+    platforms   = postgresql.meta.platforms;
+    license     = licenses.asl20;
+  };
+}
diff --git a/pkgs/servers/sql/postgresql/ext/ext/pg_ivm.nix b/pkgs/servers/sql/postgresql/ext/ext/pg_ivm.nix
new file mode 100644
index 000000000000..46c01251d503
--- /dev/null
+++ b/pkgs/servers/sql/postgresql/ext/ext/pg_ivm.nix
@@ -0,0 +1,31 @@
+{ lib, stdenv, fetchFromGitHub, postgresql }:
+
+stdenv.mkDerivation rec {
+  pname = "pg_ivm";
+  version = "1.8";
+
+  src = fetchFromGitHub {
+    owner = "sraoss";
+    repo = pname;
+    rev = "v${version}";
+    hash = "sha256-HncWX3jx9sEvxGGMMZ9QT4tDQ4JYbkNrFw2aZHgCVE8=";
+  };
+
+  buildInputs = [ postgresql ];
+
+  installPhase = ''
+    install -D -t $out/lib pg_ivm${postgresql.dlSuffix}
+    install -D -t $out/share/postgresql/extension *.sql
+    install -D -t $out/share/postgresql/extension *.control
+  '';
+
+  meta = with lib; {
+    description = "Materialized views with IVM (Incremental View Maintenance) for PostgreSQL";
+    homepage = "https://github.com/sraoss/pg_ivm";
+    changelog = "https://github.com/sraoss/pg_ivm/releases/tag/v${version}";
+    maintainers = with maintainers; [ ivan ];
+    platforms = postgresql.meta.platforms;
+    license = licenses.postgresql;
+    broken = versionOlder postgresql.version "13";
+  };
+}
diff --git a/pkgs/servers/sql/postgresql/ext/ext/pg_net.nix b/pkgs/servers/sql/postgresql/ext/ext/pg_net.nix
new file mode 100644
index 000000000000..a86f53eeef05
--- /dev/null
+++ b/pkgs/servers/sql/postgresql/ext/ext/pg_net.nix
@@ -0,0 +1,34 @@
+{ lib, stdenv, fetchFromGitHub, curl, postgresql }:
+
+stdenv.mkDerivation rec {
+  pname = "pg_net";
+  version = "0.8.0";
+
+  buildInputs = [ curl postgresql ];
+
+  src = fetchFromGitHub {
+    owner  = "supabase";
+    repo   = pname;
+    rev    = "refs/tags/v${version}";
+    hash   = "sha256-ZPsRPWV1G3lMM2mT+H139Wvgoy8QnmeUbzEnGeDJmZA=";
+  };
+
+  env.NIX_CFLAGS_COMPILE = "-Wno-error";
+
+  installPhase = ''
+    mkdir -p $out/{lib,share/postgresql/extension}
+
+    cp *${postgresql.dlSuffix} $out/lib
+    cp sql/*.sql $out/share/postgresql/extension
+    cp *.control $out/share/postgresql/extension
+  '';
+
+  meta = with lib; {
+    description = "Async networking for Postgres";
+    homepage    = "https://github.com/supabase/pg_net";
+    changelog   = "https://github.com/supabase/pg_net/releases/tag/v${version}";
+    maintainers = with maintainers; [ thoughtpolice ];
+    platforms   = postgresql.meta.platforms;
+    license     = licenses.postgresql;
+  };
+}
diff --git a/pkgs/servers/sql/postgresql/ext/ext/pg_partman.nix b/pkgs/servers/sql/postgresql/ext/ext/pg_partman.nix
new file mode 100644
index 000000000000..10e899f810d0
--- /dev/null
+++ b/pkgs/servers/sql/postgresql/ext/ext/pg_partman.nix
@@ -0,0 +1,34 @@
+{ lib, stdenv, fetchFromGitHub, postgresql }:
+
+stdenv.mkDerivation rec {
+  pname = "pg_partman";
+  version = "5.0.1";
+
+  buildInputs = [ postgresql ];
+
+  src = fetchFromGitHub {
+    owner  = "pgpartman";
+    repo   = pname;
+    rev    = "refs/tags/v${version}";
+    sha256 = "sha256-sJODpyRgqpeg/Lb584wNgCCFRaH22ELcbof1bA612aw=";
+  };
+
+  installPhase = ''
+    mkdir -p $out/{lib,share/postgresql/extension}
+
+    cp src/*${postgresql.dlSuffix} $out/lib
+    cp updates/*     $out/share/postgresql/extension
+    cp -r sql/*      $out/share/postgresql/extension
+    cp *.control     $out/share/postgresql/extension
+  '';
+
+  meta = with lib; {
+    description = "Partition management extension for PostgreSQL";
+    homepage    = "https://github.com/pgpartman/pg_partman";
+    changelog   = "https://github.com/pgpartman/pg_partman/blob/v${version}/CHANGELOG.md";
+    maintainers = with maintainers; [ ggpeti ];
+    platforms   = postgresql.meta.platforms;
+    license     = licenses.postgresql;
+    broken      = versionOlder postgresql.version "14";
+  };
+}
diff --git a/pkgs/servers/sql/postgresql/ext/ext/pg_rational.nix b/pkgs/servers/sql/postgresql/ext/ext/pg_rational.nix
new file mode 100644
index 000000000000..df80ea49a541
--- /dev/null
+++ b/pkgs/servers/sql/postgresql/ext/ext/pg_rational.nix
@@ -0,0 +1,39 @@
+{ stdenv
+, fetchFromGitHub
+, lib
+, postgresql
+}:
+
+stdenv.mkDerivation rec {
+  pname = "pg_rational";
+  version = "0.0.2";
+
+  src = fetchFromGitHub {
+    owner  = "begriffs";
+    repo   = "pg_rational";
+    rev    = "v${version}";
+    sha256 = "sha256-Sp5wuX2nP3KGyWw7MFa11rI1CPIKIWBt8nvBSsASIEw=";
+  };
+
+  buildInputs = [ postgresql ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/{lib,share/postgresql/extension}
+
+    cp *${postgresql.dlSuffix} $out/lib
+    cp *.sql     $out/share/postgresql/extension
+    cp *.control $out/share/postgresql/extension
+
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    description = "Precise fractional arithmetic for PostgreSQL";
+    homepage    = "https://github.com/begriffs/pg_rational";
+    maintainers = with maintainers; [ netcrns ];
+    platforms   = postgresql.meta.platforms;
+    license     = licenses.mit;
+  };
+}
diff --git a/pkgs/servers/sql/postgresql/ext/ext/pg_relusage.nix b/pkgs/servers/sql/postgresql/ext/ext/pg_relusage.nix
new file mode 100644
index 000000000000..1fe9fd3cac87
--- /dev/null
+++ b/pkgs/servers/sql/postgresql/ext/ext/pg_relusage.nix
@@ -0,0 +1,29 @@
+{ lib, stdenv, fetchFromGitHub, postgresql }:
+
+stdenv.mkDerivation rec {
+  pname = "pg_relusage";
+  version = "0.0.1";
+
+  buildInputs = [ postgresql ];
+
+  src = fetchFromGitHub {
+    owner  = "adept";
+    repo   = pname;
+    rev    = "refs/tags/${version}";
+    sha256 = "8hJNjQ9MaBk3J9a73l+yQMwMW/F2N8vr5PO2o+5GvYs=";
+  };
+
+  installPhase = ''
+    install -D -t $out/lib *${postgresql.dlSuffix}
+    install -D -t $out/share/postgresql/extension *.sql
+    install -D -t $out/share/postgresql/extension *.control
+  '';
+
+  meta = with lib; {
+    description = "pg_relusage extension for PostgreSQL: discover and log the relations used in your statements";
+    homepage    = "https://github.com/adept/pg_relusage";
+    maintainers = with maintainers; [ thenonameguy ];
+    platforms   = postgresql.meta.platforms;
+    license     = licenses.postgresql;
+  };
+}
diff --git a/pkgs/servers/sql/postgresql/ext/ext/pg_repack.nix b/pkgs/servers/sql/postgresql/ext/ext/pg_repack.nix
new file mode 100644
index 000000000000..c265ae39ca46
--- /dev/null
+++ b/pkgs/servers/sql/postgresql/ext/ext/pg_repack.nix
@@ -0,0 +1,66 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, openssl
+, postgresql
+, postgresqlTestHook
+, readline
+, testers
+, zlib
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "pg_repack";
+  version = "1.5.0";
+
+  buildInputs = postgresql.buildInputs ++ [ postgresql ];
+
+  src = fetchFromGitHub {
+    owner = "reorg";
+    repo = "pg_repack";
+    rev = "ver_${finalAttrs.version}";
+    sha256 = "sha256-do80phyMxwcRIkYyUt9z02z7byNQhK+pbSaCUmzG+4c=";
+  };
+
+  installPhase = ''
+    install -D bin/pg_repack -t $out/bin/
+    install -D lib/pg_repack${postgresql.dlSuffix} -t $out/lib/
+    install -D lib/{pg_repack--${finalAttrs.version}.sql,pg_repack.control} -t $out/share/postgresql/extension
+  '';
+
+  passthru.tests = {
+    version = testers.testVersion {
+      package = finalAttrs.finalPackage;
+    };
+    extension = stdenv.mkDerivation {
+      name = "plpgsql-check-test";
+      dontUnpack = true;
+      doCheck = true;
+      buildInputs = [ postgresqlTestHook ];
+      nativeCheckInputs = [ (postgresql.withPackages (ps: [ ps.pg_repack ])) ];
+      postgresqlTestUserOptions = "LOGIN SUPERUSER";
+      failureHook = "postgresqlStop";
+      checkPhase = ''
+        runHook preCheck
+        psql -a -v ON_ERROR_STOP=1 -c "CREATE EXTENSION pg_repack;"
+        runHook postCheck
+      '';
+      installPhase = "touch $out";
+    };
+  };
+
+  meta = with lib; {
+    description = "Reorganize tables in PostgreSQL databases with minimal locks";
+    longDescription = ''
+      pg_repack is a PostgreSQL extension which lets you remove bloat from tables and indexes, and optionally restore
+      the physical order of clustered indexes. Unlike CLUSTER and VACUUM FULL it works online, without holding an
+      exclusive lock on the processed tables during processing. pg_repack is efficient to boot,
+      with performance comparable to using CLUSTER directly.
+    '';
+    homepage = "https://github.com/reorg/pg_repack";
+    license = licenses.bsd3;
+    maintainers = with maintainers; [ danbst ];
+    inherit (postgresql.meta) platforms;
+    mainProgram = "pg_repack";
+  };
+})
diff --git a/pkgs/servers/sql/postgresql/ext/ext/pg_safeupdate.nix b/pkgs/servers/sql/postgresql/ext/ext/pg_safeupdate.nix
new file mode 100644
index 000000000000..4c601896b45b
--- /dev/null
+++ b/pkgs/servers/sql/postgresql/ext/ext/pg_safeupdate.nix
@@ -0,0 +1,28 @@
+{ lib, stdenv, fetchFromGitHub, postgresql }:
+
+stdenv.mkDerivation rec {
+  pname = "pg-safeupdate";
+  version = "1.5";
+
+  buildInputs = [ postgresql ];
+
+  src = fetchFromGitHub {
+    owner  = "eradman";
+    repo   = pname;
+    rev    = version;
+    sha256 = "sha256-RRSpkWLFuif+6RCncnsb1NnjKnIIRY9KgebKkjCN5cs=";
+  };
+
+  installPhase = ''
+    install -D safeupdate${postgresql.dlSuffix} -t $out/lib
+  '';
+
+  meta = with lib; {
+    description = "A simple extension to PostgreSQL that requires criteria for UPDATE and DELETE";
+    homepage    = "https://github.com/eradman/pg-safeupdate";
+    changelog   = "https://github.com/eradman/pg-safeupdate/raw/${src.rev}/NEWS";
+    platforms   = postgresql.meta.platforms;
+    license     = licenses.postgresql;
+    broken      = versionOlder postgresql.version "14";
+  };
+}
diff --git a/pkgs/servers/sql/postgresql/ext/ext/pg_similarity.nix b/pkgs/servers/sql/postgresql/ext/ext/pg_similarity.nix
new file mode 100644
index 000000000000..227ea8357861
--- /dev/null
+++ b/pkgs/servers/sql/postgresql/ext/ext/pg_similarity.nix
@@ -0,0 +1,32 @@
+{ stdenv, lib, fetchFromGitHub, gcc, postgresql }:
+
+stdenv.mkDerivation {
+
+  pname = "pg_similarity";
+  version = "1.0";
+  src = fetchFromGitHub {
+    owner = "eulerto";
+    repo = "pg_similarity";
+    rev = "be1a8b08c8716e59b89982557da9ea68cdf868c5";
+    sha256 = "1z4v4r2yccdr8kz3935fnk1bc5vj0qj0apscldyap4wxlyi89xim";
+  };
+
+  buildInputs = [ postgresql gcc ];
+  buildPhase = "USE_PGXS=1 make";
+  installPhase = ''
+    install -D pg_similarity${postgresql.dlSuffix} -t $out/lib/
+    install -D ./{pg_similarity--unpackaged--1.0.sql,pg_similarity--1.0.sql,pg_similarity.control} -t $out/share/postgresql/extension
+  '';
+
+  meta = {
+    description = "An extension to support similarity queries on PostgreSQL";
+    longDescription = ''
+       pg_similarity is an extension to support similarity queries on PostgreSQL. The implementation
+       is tightly integrated in the RDBMS in the sense that it defines operators so instead of the traditional
+       operators (= and <>) you can use ~~~ and ~!~ (any of these operators represents a similarity function).
+    '';
+    platforms = postgresql.meta.platforms;
+    license = lib.licenses.gpl2;
+    maintainers = with lib.maintainers; [ danbst ];
+  };
+}
diff --git a/pkgs/servers/sql/postgresql/ext/ext/pg_squeeze.nix b/pkgs/servers/sql/postgresql/ext/ext/pg_squeeze.nix
new file mode 100644
index 000000000000..c9f32f634888
--- /dev/null
+++ b/pkgs/servers/sql/postgresql/ext/ext/pg_squeeze.nix
@@ -0,0 +1,67 @@
+{ lib, stdenv, fetchFromGitHub, postgresql, postgresqlTestHook }:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "pg_squeeze";
+  version = "1.6.2";
+
+  src = fetchFromGitHub {
+    owner = "cybertec-postgresql";
+    repo = "pg_squeeze";
+    rev = "REL${builtins.replaceStrings ["."] ["_"] finalAttrs.version}";
+    hash = "sha256-YS13iIpQ4NJe0N6bRVa2RDxEMwEzBc2mjNYM5/Vqjn8=";
+  };
+
+  buildInputs = [
+    postgresql
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    install -D -t $out/lib pg_squeeze${postgresql.dlSuffix}
+    install -D -t $out/share/postgresql/extension pg_squeeze-*.sql
+    install -D -t $out/share/postgresql/extension pg_squeeze.control
+
+    runHook postInstall
+  '';
+
+  passthru.tests.extension = stdenv.mkDerivation {
+    name = "pg_squeeze-test";
+    dontUnpack = true;
+    doCheck = true;
+    nativeCheckInputs = [ postgresqlTestHook (postgresql.withPackages (_: [ finalAttrs.finalPackage ])) ];
+    failureHook = "postgresqlStop";
+    postgresqlTestUserOptions = "LOGIN SUPERUSER";
+    postgresqlExtraSettings = ''
+      wal_level = logical
+      shared_preload_libraries = 'pg_squeeze'
+    '';
+    passAsFile = [ "sql" ];
+    sql = ''
+      CREATE EXTENSION pg_squeeze;
+
+      SELECT squeeze.start_worker();
+
+      CREATE TABLE a(i int PRIMARY KEY, j int);
+      INSERT INTO a(i, j) SELECT x, x FROM generate_series(1, 20) AS g(x);
+      INSERT INTO squeeze.tables (tabschema, tabname, schedule)
+      VALUES ('public', 'a', ('{30}', '{22}', NULL, NULL, '{3, 5}'));
+      SELECT squeeze.squeeze_table('public', 'a', NULL, NULL, NULL);
+    '';
+    checkPhase = ''
+      runHook preCheck
+      psql -a -v ON_ERROR_STOP=1 -f $sqlPath
+      runHook postCheck
+    '';
+    installPhase = "touch $out";
+  };
+
+  meta = with lib; {
+    description = "A PostgreSQL extension for automatic bloat cleanup";
+    homepage = "https://github.com/cybertec-postgresql/pg_squeeze";
+    changelog = "https://github.com/cybertec-postgresql/pg_squeeze/blob/${finalAttrs.src.rev}/NEWS";
+    license = licenses.mit;
+    maintainers = [ maintainers.marsam ];
+    platforms = postgresql.meta.platforms;
+  };
+})
diff --git a/pkgs/servers/sql/postgresql/ext/ext/pg_topn.nix b/pkgs/servers/sql/postgresql/ext/ext/pg_topn.nix
new file mode 100644
index 000000000000..2a11417c9083
--- /dev/null
+++ b/pkgs/servers/sql/postgresql/ext/ext/pg_topn.nix
@@ -0,0 +1,32 @@
+{ lib, stdenv, fetchFromGitHub, postgresql }:
+
+stdenv.mkDerivation rec {
+  pname = "pg_topn";
+  version = "2.6.0";
+
+  buildInputs = [ postgresql ];
+
+  src = fetchFromGitHub {
+    owner  = "citusdata";
+    repo   = "postgresql-topn";
+    rev    = "refs/tags/v${version}";
+    sha256 = "sha256-kq3P+a9NWLKN/CsISGHfInbeL4ex4KIeDhTKyyN7FVE=";
+  };
+
+  installPhase = ''
+    mkdir -p $out/{lib,share/postgresql/extension}
+
+    cp *${postgresql.dlSuffix} $out/lib
+    cp *.sql     $out/share/postgresql/extension
+    cp *.control $out/share/postgresql/extension
+  '';
+
+  meta = with lib; {
+    description = "Efficient querying of 'top values' for PostgreSQL";
+    homepage    = "https://github.com/citusdata/postgresql-topn";
+    changelog   = "https://github.com/citusdata/postgresql-topn/raw/v${version}/CHANGELOG.md";
+    maintainers = with maintainers; [ thoughtpolice ];
+    platforms   = postgresql.meta.platforms;
+    license     = licenses.agpl3Only;
+  };
+}
diff --git a/pkgs/servers/sql/postgresql/ext/ext/pg_uuidv7.nix b/pkgs/servers/sql/postgresql/ext/ext/pg_uuidv7.nix
new file mode 100644
index 000000000000..7abeba5adda1
--- /dev/null
+++ b/pkgs/servers/sql/postgresql/ext/ext/pg_uuidv7.nix
@@ -0,0 +1,34 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, postgresql
+}:
+
+stdenv.mkDerivation rec {
+  pname = "pg_uuidv7";
+  version = "1.4.1";
+
+  buildInputs = [ postgresql ];
+
+  src = fetchFromGitHub {
+    owner = "fboulnois";
+    repo = "pg_uuidv7";
+    rev = "v${version}";
+    hash = "sha256-1qEsDCcULceMqvR3DIC5rOfpzn2PYbFGq0H8p2+9GR4=";
+  };
+
+  installPhase = ''
+      install -D -t $out/lib pg_uuidv7${postgresql.dlSuffix}
+      install -D {sql/pg_uuidv7--${lib.versions.majorMinor version}.sql,pg_uuidv7.control} -t $out/share/postgresql/extension
+  '';
+
+  meta = with lib; {
+    description = "A tiny Postgres extension to create version 7 UUIDs";
+    homepage = "https://github.com/fboulnois/pg_uuidv7";
+    changelog = "https://github.com/fboulnois/pg_uuidv7/blob/main/CHANGELOG.md";
+    maintainers = with maintainers; [ gaelreyrol ];
+    platforms = postgresql.meta.platforms;
+    license = licenses.mpl20;
+    broken = versionOlder postgresql.version "13";
+  };
+}
diff --git a/pkgs/servers/sql/postgresql/ext/ext/pgaudit.nix b/pkgs/servers/sql/postgresql/ext/ext/pgaudit.nix
new file mode 100644
index 000000000000..f4c03d611f50
--- /dev/null
+++ b/pkgs/servers/sql/postgresql/ext/ext/pgaudit.nix
@@ -0,0 +1,56 @@
+{ lib, stdenv, fetchFromGitHub, libkrb5, openssl, postgresql }:
+
+let
+  source = {
+    "16" = {
+      version = "16.0";
+      hash = "sha256-8+tGOl1U5y9Zgu+9O5UDDE4bec4B0JC/BQ6GLhHzQzc=";
+    };
+    "15" = {
+      version = "1.7.0";
+      hash = "sha256-8pShPr4HJaJQPjW1iPJIpj3CutTx8Tgr+rOqoXtgCcw=";
+    };
+    "14" = {
+      version = "1.6.2";
+      hash = "sha256-Bl7Jk2B0deZUDiI391vk4nilwuVGHd1wuaQRSCoA3Mk=";
+    };
+    "13" = {
+      version = "1.5.2";
+      hash = "sha256-fyf2Ym0fAAXjc28iFCGDEftPAyDLXmEgi/0DaTJJiIg=";
+    };
+    "12" = {
+      version = "1.4.3";
+      hash = "sha256-c8/xUFIHalu2bMCs57DeylK0oW0VnQwmUCpdp+tYqk4=";
+    };
+  }.${lib.versions.major postgresql.version} or (throw "Source for pgaudit is not available for ${postgresql.version}");
+in
+stdenv.mkDerivation {
+  pname = "pgaudit";
+  inherit (source) version;
+
+  src = fetchFromGitHub {
+    owner = "pgaudit";
+    repo = "pgaudit";
+    rev = source.version;
+    hash = source.hash;
+  };
+
+  buildInputs = [ libkrb5 openssl postgresql ];
+
+  makeFlags = [ "USE_PGXS=1" ];
+
+  installPhase = ''
+    install -D -t $out/lib pgaudit${postgresql.dlSuffix}
+    install -D -t $out/share/postgresql/extension *.sql
+    install -D -t $out/share/postgresql/extension *.control
+  '';
+
+  meta = with lib; {
+    description = "Open Source PostgreSQL Audit Logging";
+    homepage = "https://github.com/pgaudit/pgaudit";
+    changelog = "https://github.com/pgaudit/pgaudit/releases/tag/${source.version}";
+    maintainers = with maintainers; [ idontgetoutmuch ];
+    platforms = postgresql.meta.platforms;
+    license = licenses.postgresql;
+  };
+}
diff --git a/pkgs/servers/sql/postgresql/ext/ext/pgjwt.nix b/pkgs/servers/sql/postgresql/ext/ext/pgjwt.nix
new file mode 100644
index 000000000000..2b6ee2edaf85
--- /dev/null
+++ b/pkgs/servers/sql/postgresql/ext/ext/pgjwt.nix
@@ -0,0 +1,31 @@
+{ lib, stdenv, fetchFromGitHub, postgresql, unstableGitUpdater }:
+
+stdenv.mkDerivation {
+  pname = "pgjwt";
+  version = "unstable-2023-03-02";
+
+  src = fetchFromGitHub {
+    owner  = "michelp";
+    repo   = "pgjwt";
+    rev    = "f3d82fd30151e754e19ce5d6a06c71c20689ce3d";
+    sha256 = "sha256-nDZEDf5+sFc1HDcG2eBNQj+kGcdAYRXJseKi9oww+JU=";
+  };
+
+  dontBuild = true;
+  installPhase = ''
+    mkdir -p $out/share/postgresql/extension
+    cp pg*sql *.control $out/share/postgresql/extension
+  '';
+
+  passthru.updateScript = unstableGitUpdater { };
+
+  meta = with lib; {
+    description = "PostgreSQL implementation of JSON Web Tokens";
+    longDescription = ''
+      sign() and verify() functions to create and verify JSON Web Tokens.
+    '';
+    license = licenses.mit;
+    platforms = postgresql.meta.platforms;
+    maintainers = with maintainers; [spinus];
+  };
+}
diff --git a/pkgs/servers/sql/postgresql/ext/ext/pgroonga.nix b/pkgs/servers/sql/postgresql/ext/ext/pgroonga.nix
new file mode 100644
index 000000000000..28303612fef3
--- /dev/null
+++ b/pkgs/servers/sql/postgresql/ext/ext/pgroonga.nix
@@ -0,0 +1,44 @@
+{ lib, stdenv, fetchurl, pkg-config, postgresql, msgpack-c, groonga }:
+
+stdenv.mkDerivation rec {
+  pname = "pgroonga";
+  version = "3.1.8";
+
+  src = fetchurl {
+    url = "https://packages.groonga.org/source/${pname}/${pname}-${version}.tar.gz";
+    hash = "sha256-Wjh0NJK6IfcI30R7HKCsB87/lxXZYEqiMD9t2nldCW4=";
+  };
+
+  nativeBuildInputs = [ pkg-config ];
+  buildInputs = [ postgresql msgpack-c groonga ];
+
+  makeFlags = [
+    "HAVE_MSGPACK=1"
+    "MSGPACK_PACKAGE_NAME=msgpack-c"
+  ];
+
+  installPhase = ''
+    install -D pgroonga${postgresql.dlSuffix} -t $out/lib/
+    install -D pgroonga.control -t $out/share/postgresql/extension
+    install -D data/pgroonga-*.sql -t $out/share/postgresql/extension
+
+    install -D pgroonga_database${postgresql.dlSuffix} -t $out/lib/
+    install -D pgroonga_database.control -t $out/share/postgresql/extension
+    install -D data/pgroonga_database-*.sql -t $out/share/postgresql/extension
+  '';
+
+  meta = with lib; {
+    description = "A PostgreSQL extension to use Groonga as the index";
+    longDescription = ''
+      PGroonga is a PostgreSQL extension to use Groonga as the index.
+      PostgreSQL supports full text search against languages that use only alphabet and digit.
+      It means that PostgreSQL doesn't support full text search against Japanese, Chinese and so on.
+      You can use super fast full text search feature against all languages by installing PGroonga into your PostgreSQL.
+    '';
+    homepage = "https://pgroonga.github.io/";
+    changelog = "https://github.com/pgroonga/pgroonga/releases/tag/${version}";
+    license = licenses.postgresql;
+    platforms = postgresql.meta.platforms;
+    maintainers = with maintainers; [ DerTim1 ];
+  };
+}
diff --git a/pkgs/servers/sql/postgresql/ext/ext/pgrouting.nix b/pkgs/servers/sql/postgresql/ext/ext/pgrouting.nix
new file mode 100644
index 000000000000..323f8a4ec090
--- /dev/null
+++ b/pkgs/servers/sql/postgresql/ext/ext/pgrouting.nix
@@ -0,0 +1,31 @@
+{ lib, stdenv, fetchFromGitHub, postgresql, perl, cmake, boost }:
+
+stdenv.mkDerivation rec {
+  pname = "pgrouting";
+  version = "3.6.1";
+
+  nativeBuildInputs = [ cmake perl ];
+  buildInputs = [ postgresql boost ];
+
+  src = fetchFromGitHub {
+    owner  = "pgRouting";
+    repo   = pname;
+    rev    = "v${version}";
+    hash   = "sha256-DyrBVGBLUkg0ODuHV3mCkyod2/hEtpZfLSvnrEQObaI=";
+  };
+
+  installPhase = ''
+    install -D lib/*.so                        -t $out/lib
+    install -D sql/pgrouting--${version}.sql   -t $out/share/postgresql/extension
+    install -D sql/common/pgrouting.control    -t $out/share/postgresql/extension
+  '';
+
+  meta = with lib; {
+    description = "A PostgreSQL/PostGIS extension that provides geospatial routing functionality";
+    homepage    = "https://pgrouting.org/";
+    changelog   = "https://github.com/pgRouting/pgrouting/releases/tag/v${version}";
+    maintainers = with maintainers; teams.geospatial.members ++ [ steve-chavez ];
+    platforms   = postgresql.meta.platforms;
+    license     = licenses.gpl2Plus;
+  };
+}
diff --git a/pkgs/servers/sql/postgresql/ext/ext/pgsodium.nix b/pkgs/servers/sql/postgresql/ext/ext/pgsodium.nix
new file mode 100644
index 000000000000..4057fd78fee8
--- /dev/null
+++ b/pkgs/servers/sql/postgresql/ext/ext/pgsodium.nix
@@ -0,0 +1,73 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, libsodium
+, postgresql
+, postgresqlTestHook
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "pgsodium";
+  version = "3.1.9";
+
+  src = fetchFromGitHub {
+    owner = "michelp";
+    repo = "pgsodium";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-Y8xL3PxF1GQV1JIgolMI1e8oGcUvWAgrPv84om7wKP8=";
+  };
+
+  buildInputs = [
+    libsodium
+    postgresql
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    install -D -t $out/lib pgsodium${postgresql.dlSuffix}
+    install -D -t $out/share/postgresql/extension sql/pgsodium-*.sql
+    install -D -t $out/share/postgresql/extension pgsodium.control
+
+    install -D -t $out/share/pgsodium/getkey_scripts getkey_scripts/*
+    ln -s $out/share/pgsodium/getkey_scripts/pgsodium_getkey_urandom.sh $out/share/postgresql/extension/pgsodium_getkey
+
+    runHook postInstall
+  '';
+
+  passthru.tests.extension = stdenv.mkDerivation {
+    name = "pgsodium-test";
+    dontUnpack = true;
+    doCheck = true;
+    nativeCheckInputs = [ postgresqlTestHook (postgresql.withPackages (_: [ finalAttrs.finalPackage ])) ];
+    failureHook = "postgresqlStop";
+    postgresqlTestUserOptions = "LOGIN SUPERUSER";
+    postgresqlExtraSettings = ''
+      shared_preload_libraries=pgsodium
+    '';
+    passAsFile = [ "sql" ];
+    sql = ''
+      CREATE EXTENSION pgsodium;
+
+      SELECT pgsodium.version();
+      SELECT pgsodium.crypto_auth_keygen();
+      SELECT pgsodium.randombytes_random() FROM generate_series(0, 5);
+      SELECT * FROM pgsodium.crypto_box_new_keypair();
+    '';
+    checkPhase = ''
+      runHook preCheck
+      psql -a -v ON_ERROR_STOP=1 -f $sqlPath
+      runHook postCheck
+    '';
+    installPhase = "touch $out";
+  };
+
+  meta = with lib; {
+    description = "Modern cryptography for PostgreSQL using libsodium";
+    homepage = "https://github.com/michelp/pgsodium";
+    changelog = "https://github.com/michelp/pgsodium/releases/tag/v${finalAttrs.version}";
+    license = licenses.postgresql;
+    maintainers = [ maintainers.marsam ];
+    platforms = postgresql.meta.platforms;
+  };
+})
diff --git a/pkgs/servers/sql/postgresql/ext/ext/pgsql-http.nix b/pkgs/servers/sql/postgresql/ext/ext/pgsql-http.nix
new file mode 100644
index 000000000000..f2fc5a329f87
--- /dev/null
+++ b/pkgs/servers/sql/postgresql/ext/ext/pgsql-http.nix
@@ -0,0 +1,30 @@
+{ lib, stdenv, fetchFromGitHub, curl, postgresql }:
+
+stdenv.mkDerivation rec {
+  pname = "pgsql-http";
+  version = "1.6.0";
+
+  src = fetchFromGitHub {
+    owner = "pramsey";
+    repo = "pgsql-http";
+    rev = "v${version}";
+    hash = "sha256-CPHfx7vhWfxkXsoKTzyFuTt47BPMvzi/pi1leGcuD60=";
+  };
+
+  buildInputs = [ curl postgresql ];
+
+  installPhase = ''
+    install -D -t $out/lib *${postgresql.dlSuffix}
+    install -D -t $out/share/postgresql/extension *.sql
+    install -D -t $out/share/postgresql/extension *.control
+  '';
+
+  meta = with lib; {
+    description = "HTTP client for PostgreSQL, retrieve a web page from inside the database";
+    homepage = "https://github.com/pramsey/pgsql-http";
+    changelog = "https://github.com/pramsey/pgsql-http/releases/tag/v${version}";
+    maintainers = [ maintainers.marsam ];
+    platforms = postgresql.meta.platforms;
+    license = licenses.mit;
+  };
+}
diff --git a/pkgs/servers/sql/postgresql/ext/ext/pgtap.nix b/pkgs/servers/sql/postgresql/ext/ext/pgtap.nix
new file mode 100644
index 000000000000..f1514e1ae8d3
--- /dev/null
+++ b/pkgs/servers/sql/postgresql/ext/ext/pgtap.nix
@@ -0,0 +1,65 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, perl
+, perlPackages
+, postgresql
+, postgresqlTestHook
+, which
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "pgtap";
+  version = "1.3.2";
+
+  src = fetchFromGitHub {
+    owner = "theory";
+    repo = "pgtap";
+    rev = "v${finalAttrs.version}";
+    sha256 = "sha256-jPfYp94mZenKctCW+3tyyvdgVKW6TDsG1/dbBlHK3vE=";
+  };
+
+  nativeBuildInputs = [ postgresql perl perlPackages.TAPParserSourceHandlerpgTAP which ];
+
+  installPhase = ''
+    install -D {sql/pgtap--${finalAttrs.version}.sql,pgtap.control} -t $out/share/postgresql/extension
+  '';
+
+  passthru.tests.extension = stdenv.mkDerivation {
+    name = "pgtap-test";
+    dontUnpack = true;
+    doCheck = true;
+    nativeCheckInputs = [ postgresqlTestHook (postgresql.withPackages (_: [ finalAttrs.finalPackage ])) ];
+    passAsFile = [ "sql" ];
+    sql = ''
+      CREATE EXTENSION pgtap;
+
+      BEGIN;
+      SELECT plan(1);
+      SELECT pass('Test passed');
+      SELECT * FROM finish();
+      ROLLBACK;
+    '';
+    failureHook = "postgresqlStop";
+    checkPhase = ''
+      runHook preCheck
+      psql -a -v ON_ERROR_STOP=1 -f $sqlPath
+      runHook postCheck
+    '';
+    installPhase = "touch $out";
+  };
+
+  meta = with lib; {
+    description = "A unit testing framework for PostgreSQL";
+    longDescription = ''
+      pgTAP is a unit testing framework for PostgreSQL written in PL/pgSQL and PL/SQL.
+      It includes a comprehensive collection of TAP-emitting assertion functions,
+      as well as the ability to integrate with other TAP-emitting test frameworks.
+      It can also be used in the xUnit testing style.
+    '';
+    maintainers = with maintainers; [ willibutz ];
+    homepage = "https://pgtap.org";
+    inherit (postgresql.meta) platforms;
+    license = licenses.mit;
+  };
+})
diff --git a/pkgs/servers/sql/postgresql/ext/ext/pgvector.nix b/pkgs/servers/sql/postgresql/ext/ext/pgvector.nix
new file mode 100644
index 000000000000..e30e59d9da93
--- /dev/null
+++ b/pkgs/servers/sql/postgresql/ext/ext/pgvector.nix
@@ -0,0 +1,30 @@
+{ lib, stdenv, fetchFromGitHub, postgresql }:
+
+stdenv.mkDerivation rec {
+  pname = "pgvector";
+  version = "0.6.1";
+
+  src = fetchFromGitHub {
+    owner = "pgvector";
+    repo = "pgvector";
+    rev = "v${version}";
+    hash = "sha256-NS9iNgrVnoqmAIXd4sJFnPISQvYYl8YQ84bnLjpChx4=";
+  };
+
+  buildInputs = [ postgresql ];
+
+  installPhase = ''
+    install -D -t $out/lib vector${postgresql.dlSuffix}
+    install -D -t $out/share/postgresql/extension sql/vector-*.sql
+    install -D -t $out/share/postgresql/extension vector.control
+  '';
+
+  meta = with lib; {
+    description = "Open-source vector similarity search for PostgreSQL";
+    homepage = "https://github.com/pgvector/pgvector";
+    changelog = "https://github.com/pgvector/pgvector/raw/v${version}/CHANGELOG.md";
+    license = licenses.postgresql;
+    platforms = postgresql.meta.platforms;
+    maintainers = [ maintainers.marsam ];
+  };
+}
diff --git a/pkgs/servers/sql/postgresql/ext/ext/plpgsql_check.nix b/pkgs/servers/sql/postgresql/ext/ext/plpgsql_check.nix
new file mode 100644
index 000000000000..ac6f0e948722
--- /dev/null
+++ b/pkgs/servers/sql/postgresql/ext/ext/plpgsql_check.nix
@@ -0,0 +1,46 @@
+{ lib, stdenv, fetchFromGitHub, postgresql, postgresqlTestHook }:
+
+stdenv.mkDerivation rec {
+  pname = "plpgsql-check";
+  version = "2.7.4";
+
+  src = fetchFromGitHub {
+    owner = "okbob";
+    repo = "plpgsql_check";
+    rev = "v${version}";
+    hash = "sha256-qPYH6i8XJZVH+5zM/gozf+0Kts/Tzv6fRWkayGEe+5U=";
+  };
+
+  buildInputs = [ postgresql ];
+
+  installPhase = ''
+    install -D -t $out/lib *${postgresql.dlSuffix}
+    install -D -t $out/share/postgresql/extension *.sql
+    install -D -t $out/share/postgresql/extension *.control
+  '';
+
+  passthru.tests.extension = stdenv.mkDerivation {
+    name = "plpgsql-check-test";
+    dontUnpack = true;
+    doCheck = true;
+    buildInputs = [ postgresqlTestHook ];
+    nativeCheckInputs = [ (postgresql.withPackages (ps: [ ps.plpgsql_check ])) ];
+    postgresqlTestUserOptions = "LOGIN SUPERUSER";
+    failureHook = "postgresqlStop";
+    checkPhase = ''
+      runHook preCheck
+      psql -a -v ON_ERROR_STOP=1 -c "CREATE EXTENSION plpgsql_check;"
+      runHook postCheck
+    '';
+    installPhase = "touch $out";
+  };
+
+  meta = with lib; {
+    description = "Linter tool for language PL/pgSQL";
+    homepage = "https://github.com/okbob/plpgsql_check";
+    changelog = "https://github.com/okbob/plpgsql_check/releases/tag/v${version}";
+    platforms = postgresql.meta.platforms;
+    license = licenses.mit;
+    maintainers = [ maintainers.marsam ];
+  };
+}
diff --git a/pkgs/servers/sql/postgresql/ext/ext/plr.nix b/pkgs/servers/sql/postgresql/ext/ext/plr.nix
new file mode 100644
index 000000000000..1800b424716f
--- /dev/null
+++ b/pkgs/servers/sql/postgresql/ext/ext/plr.nix
@@ -0,0 +1,31 @@
+{ lib, stdenv, fetchFromGitHub, pkg-config, R, postgresql }:
+
+stdenv.mkDerivation rec {
+  pname = "plr";
+  version = "8.4.6";
+
+  src = fetchFromGitHub {
+    owner = "postgres-plr";
+    repo = "plr";
+    rev = "REL${builtins.replaceStrings ["."] ["_"] version}";
+    sha256 = "sha256-c+wKWL66pulihVQnhdbzivrZOMD1/FfOpb+vFoHgqVg=";
+  };
+
+  nativeBuildInputs = [ pkg-config ];
+  buildInputs = [ R postgresql ];
+  preBuild = ''
+    export USE_PGXS=1
+  '';
+  installPhase = ''
+    install -D plr${postgresql.dlSuffix} -t $out/lib/
+    install -D {plr--*.sql,plr.control} -t $out/share/postgresql/extension
+  '';
+
+  meta = with lib; {
+    description = "PL/R - R Procedural Language for PostgreSQL";
+    homepage = "https://github.com/postgres-plr/plr";
+    maintainers = with maintainers; [ qoelet ];
+    platforms = postgresql.meta.platforms;
+    license = licenses.gpl2Only;
+  };
+}
diff --git a/pkgs/servers/sql/postgresql/ext/ext/plv8/0001-build-Allow-using-V8-from-system.patch b/pkgs/servers/sql/postgresql/ext/ext/plv8/0001-build-Allow-using-V8-from-system.patch
new file mode 100644
index 000000000000..05f607911f20
--- /dev/null
+++ b/pkgs/servers/sql/postgresql/ext/ext/plv8/0001-build-Allow-using-V8-from-system.patch
@@ -0,0 +1,47 @@
+diff --git a/Makefile b/Makefile
+index 38879cc..6e78eeb 100644
+--- a/Makefile
++++ b/Makefile
+@@ -20,6 +20,7 @@ OBJS = $(SRCS:.cc=.o)
+ MODULE_big = plv8-$(PLV8_VERSION)
+ EXTENSION = plv8
+ PLV8_DATA = plv8.control plv8--$(PLV8_VERSION).sql
++USE_SYSTEM_V8 = 0
+ 
+ 
+ # Platform detection
+@@ -41,6 +42,7 @@ PGXS := $(shell $(PG_CONFIG) --pgxs)
+ PG_VERSION_NUM := $(shell cat `$(PG_CONFIG) --includedir-server`/pg_config*.h \
+ 		   | perl -ne 'print $$1 and exit if /PG_VERSION_NUM\s+(\d+)/')
+ 
++ifeq ($(USE_SYSTEM_V8),0)
+ AUTOV8_DIR = build/v8
+ AUTOV8_OUT = build/v8/out.gn/obj
+ AUTOV8_STATIC_LIBS = -lv8_libplatform -lv8_libbase
+@@ -66,6 +68,7 @@ v8:
+ 	make -f Makefiles/Makefile.macos v8
+ endif
+ endif
++endif
+ 
+ # enable direct jsonb conversion by default
+ CCFLAGS += -DJSONB_DIRECT_CONVERSION
+@@ -83,6 +86,7 @@ ifdef BIGINT_GRACEFUL
+ endif
+ 
+ 
++ifeq ($(USE_SYSTEM_V8),0)
+ # We're gonna build static link.  Rip it out after include Makefile
+ SHLIB_LINK := $(filter-out -lv8, $(SHLIB_LINK))
+ 
+@@ -101,6 +105,7 @@ else
+ 		SHLIB_LINK += -lrt -std=c++14 
+ 	endif
+ endif
++endif
+ 
+ DATA = $(PLV8_DATA)
+ ifndef DISABLE_DIALECT
+-- 
+2.37.3
+
diff --git a/pkgs/servers/sql/postgresql/ext/ext/plv8/default.nix b/pkgs/servers/sql/postgresql/ext/ext/plv8/default.nix
new file mode 100644
index 000000000000..241aa610c8f9
--- /dev/null
+++ b/pkgs/servers/sql/postgresql/ext/ext/plv8/default.nix
@@ -0,0 +1,143 @@
+{ stdenv
+, lib
+, fetchFromGitHub
+, v8
+, perl
+, postgresql
+# For test
+, runCommand
+, coreutils
+, gnugrep
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "plv8";
+  version = "3.1.10";
+
+  src = fetchFromGitHub {
+    owner = "plv8";
+    repo = "plv8";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-g1A/XPC0dX2360Gzvmo9/FSQnM6Wt2K4eR0pH0p9fz4=";
+  };
+
+  patches = [
+    # Allow building with system v8.
+    # https://github.com/plv8/plv8/pull/505 (rejected)
+    ./0001-build-Allow-using-V8-from-system.patch
+  ];
+
+  nativeBuildInputs = [
+    perl
+  ];
+
+  buildInputs = [
+    v8
+    postgresql
+  ];
+
+  buildFlags = [ "all" ];
+
+  makeFlags = [
+    # Nixpkgs build a v8 monolith instead of separate v8_libplatform.
+    "USE_SYSTEM_V8=1"
+    "SHLIB_LINK=-lv8"
+    "V8_OUTDIR=${v8}/lib"
+  ];
+
+  installFlags = [
+    # PGXS only supports installing to postgresql prefix so we need to redirect this
+    "DESTDIR=${placeholder "out"}"
+  ];
+
+  # No configure script.
+  dontConfigure = true;
+
+  postPatch = ''
+    patchShebangs ./generate_upgrade.sh
+    # https://github.com/plv8/plv8/pull/506
+    substituteInPlace generate_upgrade.sh \
+      --replace " 2.3.10 " " 2.3.10 2.3.11 2.3.12 2.3.13 2.3.14 2.3.15 "
+  '';
+
+  postInstall = ''
+    # Move the redirected to proper directory.
+    # There appear to be no references to the install directories
+    # so changing them does not cause issues.
+    mv "$out/nix/store"/*/* "$out"
+    rmdir "$out/nix/store"/* "$out/nix/store" "$out/nix"
+  '';
+
+  passthru = {
+    tests =
+      let
+        postgresqlWithSelf = postgresql.withPackages (_: [
+          finalAttrs.finalPackage
+        ]);
+      in {
+        smoke = runCommand "plv8-smoke-test" {} ''
+          export PATH=${lib.makeBinPath [
+            postgresqlWithSelf
+            coreutils
+            gnugrep
+          ]}
+          db="$PWD/testdb"
+          initdb "$db"
+          postgres -k "$db" -D "$db" &
+          pid="$!"
+
+          for i in $(seq 1 100); do
+            if psql -h "$db" -d postgres -c "" 2>/dev/null; then
+              break
+            elif ! kill -0 "$pid"; then
+              exit 1
+            else
+              sleep 0.1
+            fi
+          done
+
+          psql -h "$db" -d postgres -c 'CREATE EXTENSION plv8; DO $$ plv8.elog(NOTICE, plv8.version); $$ LANGUAGE plv8;' 2> "$out"
+          grep -q "${finalAttrs.version}" "$out"
+          kill -0 "$pid"
+        '';
+
+        regression = stdenv.mkDerivation {
+          name = "plv8-regression";
+          inherit (finalAttrs) src patches nativeBuildInputs buildInputs dontConfigure;
+
+          buildPhase = ''
+            runHook preBuild
+
+            # The regression tests need to be run in the order specified in the Makefile.
+            echo -e "include Makefile\nprint_regress_files:\n\t@echo \$(REGRESS)" > Makefile.regress
+            REGRESS_TESTS=$(make -f Makefile.regress print_regress_files)
+
+            ${postgresql}/lib/pgxs/src/test/regress/pg_regress \
+              --bindir='${postgresqlWithSelf}/bin' \
+              --temp-instance=regress-instance \
+              --dbname=contrib_regression \
+              $REGRESS_TESTS
+
+            runHook postBuild
+          '';
+
+          installPhase = ''
+            runHook preInstall
+
+            touch "$out"
+
+            runHook postInstall
+          '';
+        };
+      };
+  };
+
+  meta = with lib; {
+    description = "V8 Engine Javascript Procedural Language add-on for PostgreSQL";
+    homepage = "https://plv8.github.io/";
+    maintainers = with maintainers; [ marsam ];
+    platforms = [ "x86_64-linux" "aarch64-linux" ];
+    license = licenses.postgresql;
+    broken = postgresql.jitSupport;
+  };
+})
diff --git a/pkgs/servers/sql/postgresql/ext/ext/postgis.nix b/pkgs/servers/sql/postgresql/ext/ext/postgis.nix
new file mode 100644
index 000000000000..87333fe97504
--- /dev/null
+++ b/pkgs/servers/sql/postgresql/ext/ext/postgis.nix
@@ -0,0 +1,87 @@
+{ fetchurl
+, lib, stdenv
+, perl
+, libxml2
+, postgresql
+, geos
+, proj
+, gdalMinimal
+, json_c
+, pkg-config
+, file
+, protobufc
+, libiconv
+, pcre2
+, nixosTests
+}:
+
+let
+  gdal = gdalMinimal;
+in
+stdenv.mkDerivation rec {
+  pname = "postgis";
+  version = "3.4.2";
+
+  outputs = [ "out" "doc" ];
+
+  src = fetchurl {
+    url = "https://download.osgeo.org/postgis/source/postgis-${version}.tar.gz";
+    sha256 = "sha256-yMh0wAukqYSocDCva/lUSCFQIGCtRz1clvHU0INcWJI=";
+  };
+
+  buildInputs = [ libxml2 postgresql geos proj gdal json_c protobufc pcre2.dev ]
+                ++ lib.optional stdenv.isDarwin libiconv;
+  nativeBuildInputs = [ perl pkg-config ] ++ lib.optional postgresql.jitSupport postgresql.llvm;
+  dontDisableStatic = true;
+
+  # postgis config directory assumes /include /lib from the same root for json-c library
+  NIX_LDFLAGS = "-L${lib.getLib json_c}/lib"
+    # Work around https://github.com/NixOS/nixpkgs/issues/166205.
+    + lib.optionalString (stdenv.cc.isClang && stdenv.cc.libcxx != null) " -l${stdenv.cc.libcxx.cxxabi.libName}";
+
+
+  preConfigure = ''
+    sed -i 's@/usr/bin/file@${file}/bin/file@' configure
+    configureFlags="--datadir=$out/share/postgresql --datarootdir=$out/share/postgresql --bindir=$out/bin --docdir=$doc/share/doc/${pname} --with-gdalconfig=${gdal}/bin/gdal-config --with-jsondir=${json_c.dev} --disable-extension-upgrades-install"
+
+    makeFlags="PERL=${perl}/bin/perl datadir=$out/share/postgresql pkglibdir=$out/lib bindir=$out/bin docdir=$doc/share/doc/${pname}"
+  '';
+  postConfigure = ''
+    sed -i "s|@mkdir -p \$(DESTDIR)\$(PGSQL_BINDIR)||g ;
+            s|\$(DESTDIR)\$(PGSQL_BINDIR)|$prefix/bin|g
+            " \
+        "raster/loader/Makefile";
+    sed -i "s|\$(DESTDIR)\$(PGSQL_BINDIR)|$prefix/bin|g
+            " \
+        "raster/scripts/python/Makefile";
+    mkdir -p $out/bin
+
+    # postgis' build system assumes it is being installed to the same place as postgresql, and looks
+    # for the postgres binary relative to $PREFIX. We gently support this system using an illusion.
+    ln -s ${postgresql}/bin/postgres $out/bin/postgres
+  '';
+
+  # create aliases for all commands adding version information
+  postInstall = ''
+    # Teardown the illusory postgres used for building; see postConfigure.
+    rm $out/bin/postgres
+
+    for prog in $out/bin/*; do # */
+      ln -s $prog $prog-${version}
+    done
+
+    mkdir -p $doc/share/doc/postgis
+    mv doc/* $doc/share/doc/postgis/
+  '';
+
+  passthru.tests.postgis = nixosTests.postgis;
+
+  meta = with lib; {
+    description = "Geographic Objects for PostgreSQL";
+    homepage = "https://postgis.net/";
+    changelog = "https://git.osgeo.org/gitea/postgis/postgis/raw/tag/${version}/NEWS";
+    license = licenses.gpl2;
+    maintainers = with maintainers; teams.geospatial.members ++ [ marcweber ];
+    inherit (postgresql.meta) platforms;
+  };
+}
diff --git a/pkgs/servers/sql/postgresql/ext/ext/promscale_extension.nix b/pkgs/servers/sql/postgresql/ext/ext/promscale_extension.nix
new file mode 100644
index 000000000000..80de9315d985
--- /dev/null
+++ b/pkgs/servers/sql/postgresql/ext/ext/promscale_extension.nix
@@ -0,0 +1,59 @@
+{ lib
+, fetchFromGitHub
+, fetchpatch
+, buildPgxExtension
+, postgresql
+, stdenv
+, nixosTests
+}:
+
+buildPgxExtension rec {
+  inherit postgresql;
+
+  pname = "promscale_extension";
+  version = "0.8.0";
+
+  src = fetchFromGitHub {
+    owner = "timescale";
+    repo = "promscale_extension";
+    rev = version;
+    sha256 = "sha256-vyEfQMGguHrHYdBEEmbev29L2uCa/4xL9DpGIniUwfI=";
+  };
+
+  cargoSha256 = "sha256-VK9DObkg4trcGUXxxISCd0zqU3vc1Qt6NxqpgKIARCQ=";
+
+  cargoPatches = [
+    # there is a duplicate definition in the lock file which fails to build with buildRustPackage
+    (fetchpatch {
+      name = "cargo-vendor.patch";
+      url = "https://github.com/timescale/promscale_extension/commit/3048bd959430e9abc2c1d5c772ab6b4fc1dc6a95.patch";
+      hash = "sha256-xTk4Ml8GN06QlJdrvAdVK21r30ZR/S83y5A5jJPdOw4=";
+    })
+  ];
+
+  preBuild = ''
+    patchShebangs create-upgrade-symlinks.sh extract-extension-version.sh
+    ## Hack to boostrap the build because some pgx commands require this file. It gets re-generated later.
+    cp templates/promscale.control ./promscale.control
+  '';
+  postInstall = ''
+    ln -s $out/lib/promscale-${version}.so $out/lib/promscale.so
+  '';
+  passthru.tests = {
+    promscale = nixosTests.promscale;
+  };
+
+  # tests take really long
+  doCheck = false;
+
+  meta = with lib; {
+    description = "Promscale is an open source observability backend for metrics and traces powered by SQL";
+    homepage = "https://github.com/timescale/promscale_extension";
+    maintainers = with maintainers; [ anpin ];
+    platforms = postgresql.meta.platforms;
+    license = licenses.unfree;
+
+    # as it needs to be used with timescaledb, simply use the condition from there
+    broken = versionAtLeast postgresql.version "15";
+  };
+}
diff --git a/pkgs/servers/sql/postgresql/ext/ext/repmgr.nix b/pkgs/servers/sql/postgresql/ext/ext/repmgr.nix
new file mode 100644
index 000000000000..e4e8c5afdb24
--- /dev/null
+++ b/pkgs/servers/sql/postgresql/ext/ext/repmgr.nix
@@ -0,0 +1,46 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, postgresql
+, openssl
+, zlib
+, readline
+, flex
+, curl
+, json_c
+, libxcrypt
+}:
+
+stdenv.mkDerivation rec {
+  pname = "repmgr";
+  version = "5.4.1";
+
+  src = fetchFromGitHub {
+    owner = "EnterpriseDB";
+    repo = "repmgr";
+    rev = "v${version}";
+    sha256 = "sha256-OaEoP1BajVW9dt8On9Ppf8IXmAk47HHv8zKw3WlsLHw=";
+  };
+
+  nativeBuildInputs = [ flex ];
+
+  buildInputs = postgresql.buildInputs ++ [ postgresql curl json_c ];
+
+  installPhase = ''
+    mkdir -p $out/{bin,lib,share/postgresql/extension}
+
+    cp repmgr{,d} $out/bin
+    cp *${postgresql.dlSuffix} $out/lib
+    cp *.sql      $out/share/postgresql/extension
+    cp *.control  $out/share/postgresql/extension
+  '';
+
+  meta = with lib; {
+    homepage = "https://repmgr.org/";
+    description = "Replication manager for PostgreSQL cluster";
+    license = licenses.postgresql;
+    platforms = postgresql.meta.platforms;
+    maintainers = with maintainers; [ zimbatm ];
+  };
+}
+
diff --git a/pkgs/servers/sql/postgresql/ext/ext/rum.nix b/pkgs/servers/sql/postgresql/ext/ext/rum.nix
new file mode 100644
index 000000000000..0fb6635529ae
--- /dev/null
+++ b/pkgs/servers/sql/postgresql/ext/ext/rum.nix
@@ -0,0 +1,31 @@
+{ lib, stdenv, fetchFromGitHub, postgresql }:
+
+stdenv.mkDerivation rec {
+  pname = "rum";
+  version = "1.3.13";
+
+  src = fetchFromGitHub {
+    owner = "postgrespro";
+    repo = "rum";
+    rev = version;
+    hash = "sha256-yy2xeDnk3fENN+En0st4mv60nZlqPafIzwf68jwJ5fE=";
+  };
+
+  buildInputs = [ postgresql ];
+
+  makeFlags = [ "USE_PGXS=1" ];
+
+  installPhase = ''
+    install -D -t $out/lib *${postgresql.dlSuffix}
+    install -D -t $out/share/postgresql/extension *.control
+    install -D -t $out/share/postgresql/extension *.sql
+  '';
+
+  meta = with lib; {
+    description = "Full text search index method for PostgreSQL";
+    homepage = "https://github.com/postgrespro/rum";
+    license = licenses.postgresql;
+    platforms = postgresql.meta.platforms;
+    maintainers = with maintainers; [ DeeUnderscore ];
+  };
+}
diff --git a/pkgs/servers/sql/postgresql/ext/ext/smlar.nix b/pkgs/servers/sql/postgresql/ext/ext/smlar.nix
new file mode 100644
index 000000000000..3bbd19b862fd
--- /dev/null
+++ b/pkgs/servers/sql/postgresql/ext/ext/smlar.nix
@@ -0,0 +1,30 @@
+{ lib, stdenv, fetchgit, postgresql }:
+
+stdenv.mkDerivation rec {
+  pname = "smlar-unstable";
+  version = "2021-11-08";
+
+  src = fetchgit {
+    url = "git://sigaev.ru/smlar.git";
+    rev = "f2522d5f20a46a3605a761d34a3aefcdffb94e71";
+    sha256 = "sha256-AC6w7uYw0OW70pQpWbK1A3rkCnMvTJzTCAdFiY3rO7A=";
+  };
+
+  buildInputs = [ postgresql ];
+
+  makeFlags = [ "USE_PGXS=1" ];
+
+  installPhase = ''
+    install -D -t $out/lib *.so
+    install -D -t $out/share/postgresql/extension *.sql
+    install -D -t $out/share/postgresql/extension *.control
+  '';
+
+  meta = with lib; {
+    description = "Compute similary of any one-dimensional arrays";
+    homepage = "http://sigaev.ru/git/gitweb.cgi?p=smlar.git";
+    platforms = postgresql.meta.platforms;
+    license = licenses.bsd2;
+    maintainers = [ maintainers.marsam ];
+  };
+}
diff --git a/pkgs/servers/sql/postgresql/ext/ext/tds_fdw.nix b/pkgs/servers/sql/postgresql/ext/ext/tds_fdw.nix
new file mode 100644
index 000000000000..9986f2131f30
--- /dev/null
+++ b/pkgs/servers/sql/postgresql/ext/ext/tds_fdw.nix
@@ -0,0 +1,33 @@
+{ lib, stdenv, fetchFromGitHub, postgresql, freetds, unstableGitUpdater }:
+
+stdenv.mkDerivation rec {
+  pname = "tds_fdw";
+  # Move to stable version when it's released.
+  version = "unstable-2024-02-10";
+
+  buildInputs = [ postgresql freetds ];
+
+  src = fetchFromGitHub {
+    owner  = "tds-fdw";
+    repo   = "tds_fdw";
+    rev    = "f78bd38955d01d3ca357b90717588ec2f90b4991";
+    hash   = "sha256-3J8wzk0YIxRPhALd5PgVW000hzQw3r4rTrnqg9uB/Bo=";
+  };
+
+  installPhase = ''
+    version="$(sed -En "s,^default_version *= *'([^']*)'.*,\1,p" tds_fdw.control)"
+    install -D tds_fdw${postgresql.dlSuffix} -t $out/lib
+    install -D sql/tds_fdw.sql    "$out/share/postgresql/extension/tds_fdw--$version.sql"
+    install -D tds_fdw.control -t $out/share/postgresql/extension
+  '';
+
+  passthru.updateScript = unstableGitUpdater { };
+
+  meta = with lib; {
+    description = "A PostgreSQL foreign data wrapper to connect to TDS databases (Sybase and Microsoft SQL Server)";
+    homepage    = "https://github.com/tds-fdw/tds_fdw";
+    maintainers = [ maintainers.steve-chavez ];
+    platforms   = postgresql.meta.platforms;
+    license     = licenses.postgresql;
+  };
+}
diff --git a/pkgs/servers/sql/postgresql/ext/ext/temporal_tables.nix b/pkgs/servers/sql/postgresql/ext/ext/temporal_tables.nix
new file mode 100644
index 000000000000..cb401829b242
--- /dev/null
+++ b/pkgs/servers/sql/postgresql/ext/ext/temporal_tables.nix
@@ -0,0 +1,29 @@
+{ lib, stdenv, fetchFromGitHub, postgresql }:
+
+stdenv.mkDerivation rec {
+  pname = "temporal_tables";
+  version = "1.2.2";
+
+  buildInputs = [ postgresql ];
+
+  src = fetchFromGitHub {
+    owner  = "arkhipov";
+    repo   = "temporal_tables";
+    rev    = "v${version}";
+    sha256 = "sha256-7+DCSPAPhsokWDq/5IXNhd7jY6FfzxxUjlsg/VJeD3k=";
+  };
+
+  installPhase = ''
+    install -D -t $out/lib temporal_tables${postgresql.dlSuffix}
+    install -D -t $out/share/postgresql/extension *.sql
+    install -D -t $out/share/postgresql/extension *.control
+ '';
+
+  meta = with lib; {
+    description = "Temporal Tables PostgreSQL Extension";
+    homepage    = "https://github.com/arkhipov/temporal_tables";
+    maintainers = with maintainers; [ ggpeti ];
+    platforms   = postgresql.meta.platforms;
+    license     = licenses.bsd2;
+  };
+}
diff --git a/pkgs/servers/sql/postgresql/ext/ext/timescaledb.nix b/pkgs/servers/sql/postgresql/ext/ext/timescaledb.nix
new file mode 100644
index 000000000000..8e1147630a84
--- /dev/null
+++ b/pkgs/servers/sql/postgresql/ext/ext/timescaledb.nix
@@ -0,0 +1,44 @@
+{ lib, stdenv, fetchFromGitHub, cmake, postgresql, openssl, libkrb5, enableUnfree ? true }:
+
+stdenv.mkDerivation rec {
+  pname = "timescaledb${lib.optionalString (!enableUnfree) "-apache"}";
+  version = "2.14.2";
+
+  nativeBuildInputs = [ cmake ];
+  buildInputs = [ postgresql openssl libkrb5 ];
+
+  src = fetchFromGitHub {
+    owner = "timescale";
+    repo = "timescaledb";
+    rev = version;
+    hash = "sha256-gJViEWHtIczvIiQKuvvuwCfWJMxAYoBhCHhD75no6r0=";
+  };
+
+  cmakeFlags = [ "-DSEND_TELEMETRY_DEFAULT=OFF" "-DREGRESS_CHECKS=OFF" "-DTAP_CHECKS=OFF" ]
+    ++ lib.optionals (!enableUnfree) [ "-DAPACHE_ONLY=ON" ]
+    ++ lib.optionals stdenv.isDarwin [ "-DLINTER=OFF" ];
+
+  # Fix the install phase which tries to install into the pgsql extension dir,
+  # and cannot be manually overridden. This is rather fragile but works OK.
+  postPatch = ''
+    for x in CMakeLists.txt sql/CMakeLists.txt; do
+      substituteInPlace "$x" \
+        --replace 'DESTINATION "''${PG_SHAREDIR}/extension"' "DESTINATION \"$out/share/postgresql/extension\""
+    done
+
+    for x in src/CMakeLists.txt src/loader/CMakeLists.txt tsl/src/CMakeLists.txt; do
+      substituteInPlace "$x" \
+        --replace 'DESTINATION ''${PG_PKGLIBDIR}' "DESTINATION \"$out/lib\""
+    done
+  '';
+
+  meta = with lib; {
+    description = "Scales PostgreSQL for time-series data via automatic partitioning across time and space";
+    homepage = "https://www.timescale.com/";
+    changelog = "https://github.com/timescale/timescaledb/blob/${version}/CHANGELOG.md";
+    maintainers = with maintainers; [ marsam ];
+    platforms = postgresql.meta.platforms;
+    license = with licenses; if enableUnfree then tsl else asl20;
+    broken = versionOlder postgresql.version "13";
+  };
+}
diff --git a/pkgs/servers/sql/postgresql/ext/ext/timescaledb_toolkit.nix b/pkgs/servers/sql/postgresql/ext/ext/timescaledb_toolkit.nix
new file mode 100644
index 000000000000..77dd41db7f6d
--- /dev/null
+++ b/pkgs/servers/sql/postgresql/ext/ext/timescaledb_toolkit.nix
@@ -0,0 +1,67 @@
+{ lib
+, fetchFromGitHub
+, buildPgrxExtension
+, postgresql
+, nixosTests
+, cargo-pgrx
+, fetchCrate
+, nix-update-script
+, stdenv
+}:
+
+let
+  cargo-pgrx_0_10_2 = cargo-pgrx.overrideAttrs (old: rec {
+    name = "cargo-pgrx-${version}";
+    version = "0.10.2";
+
+    src = fetchCrate {
+      pname = "cargo-pgrx";
+      inherit version;
+      hash = "sha256-FqjfbJmSy5UCpPPPk4bkEyvQCnaH9zYtkI7txgIn+ls=";
+    };
+
+    cargoDeps = old.cargoDeps.overrideAttrs (_: {
+      inherit src;
+      outputHash = "sha256-XyI3RaPI3Edm/tCP2xoZemib2d2n2cAhobgk9Oafg6s=";
+    });
+  });
+
+in
+
+(buildPgrxExtension.override { cargo-pgrx = cargo-pgrx_0_10_2; }) rec {
+  inherit postgresql;
+
+  pname = "timescaledb_toolkit";
+  version = "1.18.0";
+
+  src = fetchFromGitHub {
+    owner = "timescale";
+    repo = "timescaledb-toolkit";
+    rev = version;
+    hash = "sha256-Lm/LFBkG91GeWlJL9RBqP8W0tlhBEeGQ6kXUzzv4xRE=";
+  };
+
+  cargoHash = "sha256-LME8oftHmmiN8GU3eTBTSB6m0CE+KtDFRssL1g2Cjm8=";
+  buildAndTestSubdir = "extension";
+
+  passthru = {
+    updateScript = nix-update-script { };
+    tests = {
+      timescaledb_toolkit = nixosTests.timescaledb;
+    };
+  };
+
+  # tests take really long
+  doCheck = false;
+
+  meta = with lib; {
+    description = "Provide additional tools to ease all things analytic when using TimescaleDB";
+    homepage = "https://github.com/timescale/timescaledb-toolkit";
+    maintainers = with maintainers; [ typetetris ];
+    platforms = postgresql.meta.platforms;
+    license = licenses.asl20;
+
+    # as it needs to be used with timescaledb, simply use the condition from there
+    broken = stdenv.isDarwin;
+  };
+}
diff --git a/pkgs/servers/sql/postgresql/ext/ext/tsearch_extras.nix b/pkgs/servers/sql/postgresql/ext/ext/tsearch_extras.nix
new file mode 100644
index 000000000000..b42095acd715
--- /dev/null
+++ b/pkgs/servers/sql/postgresql/ext/ext/tsearch_extras.nix
@@ -0,0 +1,28 @@
+{ lib, stdenv, fetchFromGitHub, postgresql }:
+
+stdenv.mkDerivation {
+  pname = "tsearch-extras";
+  version = "0.4";
+
+  src = fetchFromGitHub {
+    owner  = "zulip";
+    repo   = "tsearch_extras";
+    rev    = "84e78f00931c4ef261d98197d6b5d94fc141f742"; # no release tag?
+    sha256 = "18j0saqblg3jhrz38splk173xjwdf32c67ymm18m8n5y94h8d2ba";
+  };
+
+  buildInputs = [ postgresql ];
+
+  installPhase = ''
+    install -D tsearch_extras${postgresql.dlSuffix} -t $out/lib/
+    install -D ./{tsearch_extras--1.0.sql,tsearch_extras.control} -t $out/share/postgresql/extension
+  '';
+
+  meta = with lib; {
+    description = "Provides a few PostgreSQL functions for a lower-level data full text search";
+    homepage = "https://github.com/zulip/tsearch_extras/";
+    license = licenses.postgresql;
+    platforms = postgresql.meta.platforms;
+    maintainers = with maintainers; [ DerTim1 ];
+  };
+}
diff --git a/pkgs/servers/sql/postgresql/ext/ext/tsja.nix b/pkgs/servers/sql/postgresql/ext/ext/tsja.nix
new file mode 100644
index 000000000000..f62eae5b6a3e
--- /dev/null
+++ b/pkgs/servers/sql/postgresql/ext/ext/tsja.nix
@@ -0,0 +1,45 @@
+{ lib
+, fetchzip
+, nixosTests
+, stdenv
+
+, mecab
+, postgresql
+}:
+
+stdenv.mkDerivation rec {
+  pname = "tsja";
+  version = "0.5.0";
+
+  src = fetchzip {
+    url = "https://www.amris.jp/tsja/tsja-${version}.tar.xz";
+    hash = "sha256-h59UhUG/7biN8NaDiGK6kXDqfhR9uMzt8CpwbJ+PpEM=";
+  };
+
+  postPatch = ''
+    substituteInPlace Makefile \
+      --replace /usr/local/pgsql ${postgresql} \
+      --replace -L/usr/local/lib "" \
+      --replace -I/usr/local/include ""
+    substituteInPlace tsja.c --replace /usr/local/lib/mecab ${mecab}/lib/mecab
+  '';
+
+  buildInputs = [ mecab postgresql ];
+
+  installPhase = ''
+    mkdir -p $out/lib $out/share/postgresql/extension
+    mv libtsja.so $out/lib
+    mv dbinit_libtsja.txt $out/share/postgresql/extension/libtsja_dbinit.sql
+  '';
+
+  passthru.tests.tsja = nixosTests.tsja;
+
+  meta = with lib; {
+    description = "PostgreSQL extension implementing Japanese text search";
+    homepage = "https://www.amris.jp/tsja/index.html";
+    maintainers = with maintainers; [ chayleaf ];
+    # GNU-specific linker options are used
+    platforms = platforms.gnu;
+    license = licenses.gpl2Only;
+  };
+}
diff --git a/pkgs/servers/sql/postgresql/ext/ext/wal2json.nix b/pkgs/servers/sql/postgresql/ext/ext/wal2json.nix
new file mode 100644
index 000000000000..26d4cb0c1541
--- /dev/null
+++ b/pkgs/servers/sql/postgresql/ext/ext/wal2json.nix
@@ -0,0 +1,31 @@
+{ lib, stdenv, fetchFromGitHub, postgresql }:
+
+stdenv.mkDerivation rec {
+  pname = "wal2json";
+  version = "2.5";
+
+  src = fetchFromGitHub {
+    owner = "eulerto";
+    repo = "wal2json";
+    rev = "wal2json_${builtins.replaceStrings ["."] ["_"] version}";
+    sha256 = "sha256-Gpc9uDKrs/dmVSFgdgHM453+TaEnhRh9t0gDbSn8FUI=";
+  };
+
+  buildInputs = [ postgresql ];
+
+  makeFlags = [ "USE_PGXS=1" ];
+
+  installPhase = ''
+    install -D -t $out/lib *${postgresql.dlSuffix}
+    install -D -t $out/share/postgresql/extension sql/*.sql
+  '';
+
+  meta = with lib; {
+    description = "PostgreSQL JSON output plugin for changeset extraction";
+    homepage = "https://github.com/eulerto/wal2json";
+    changelog = "https://github.com/eulerto/wal2json/releases/tag/wal2json_${version}";
+    maintainers = with maintainers; [ euank ];
+    platforms = postgresql.meta.platforms;
+    license = licenses.bsd3;
+  };
+}
diff --git a/pkgs/servers/sql/postgresql/ext/h3-pg.nix b/pkgs/servers/sql/postgresql/ext/h3-pg.nix
deleted file mode 100644
index 91437de34585..000000000000
--- a/pkgs/servers/sql/postgresql/ext/h3-pg.nix
+++ /dev/null
@@ -1,76 +0,0 @@
-{ lib
-, stdenv
-, cmake
-, fetchFromGitHub
-, h3_4
-, postgresql
-, postgresqlTestHook
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "h3-pg";
-  version = "4.1.3";
-
-  src = fetchFromGitHub {
-    owner = "zachasme";
-    repo = "h3-pg";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-nkaDZ+JuMtsGUJVx70DD2coLrmc/T8/cNov7pfNF1Eg=";
-  };
-
-  postPatch = ''
-    substituteInPlace CMakeLists.txt \
-      --replace "add_subdirectory(cmake/h3)" "include_directories(${lib.getDev h3_4}/include/h3)"
-  '' + lib.optionalString stdenv.isDarwin ''
-    substituteInPlace cmake/AddPostgreSQLExtension.cmake \
-      --replace "INTERPROCEDURAL_OPTIMIZATION TRUE" ""
-  '';
-
-  nativeBuildInputs = [
-    cmake
-  ];
-
-  buildInputs = [
-    h3_4
-    postgresql
-  ];
-
-  installPhase = ''
-    install -D -t $out/lib h3/h3.so
-    install -D -t $out/share/postgresql/extension h3/h3-*.sql h3/h3.control
-    install -D -t $out/lib h3_postgis/h3_postgis.so
-    install -D -t $out/share/postgresql/extension h3_postgis/h3_postgis-*.sql h3_postgis/h3_postgis.control
-  '';
-
-  passthru.tests.extension = stdenv.mkDerivation {
-    name = "h3-pg-test";
-    dontUnpack = true;
-    doCheck = true;
-    buildInputs = [ postgresqlTestHook ];
-    nativeCheckInputs = [ (postgresql.withPackages (ps: [ ps.h3-pg ps.postgis ])) ];
-    postgresqlTestUserOptions = "LOGIN SUPERUSER";
-    passAsFile = [ "sql" ];
-    sql = ''
-      CREATE EXTENSION h3;
-      CREATE EXTENSION h3_postgis CASCADE;
-
-      SELECT h3_lat_lng_to_cell(POINT('37.3615593,-122.0553238'), 5);
-      SELECT ST_NPoints(h3_cell_to_boundary_geometry('8a63a9a99047fff'));
-    '';
-    failureHook = "postgresqlStop";
-    checkPhase = ''
-      runHook preCheck
-      psql -a -v ON_ERROR_STOP=1 -f $sqlPath
-      runHook postCheck
-    '';
-    installPhase = "touch $out";
-  };
-
-  meta = with lib; {
-    description = "PostgreSQL bindings for H3, a hierarchical hexagonal geospatial indexing system";
-    homepage = "https://github.com/zachasme/h3-pg";
-    license = licenses.asl20;
-    maintainers = with maintainers; [ marsam ];
-    inherit (postgresql.meta) platforms;
-  };
-})
diff --git a/pkgs/servers/sql/postgresql/ext/hypopg.nix b/pkgs/servers/sql/postgresql/ext/hypopg.nix
deleted file mode 100644
index 62f2e9263e76..000000000000
--- a/pkgs/servers/sql/postgresql/ext/hypopg.nix
+++ /dev/null
@@ -1,29 +0,0 @@
-{ lib, stdenv, fetchFromGitHub, postgresql }:
-
-stdenv.mkDerivation rec {
-  pname = "hypopg";
-  version = "1.4.0";
-
-  src = fetchFromGitHub {
-    owner = "HypoPG";
-    repo = "hypopg";
-    rev = version;
-    hash = "sha256-YzQnkQi9BlDryUySnWHWeTanhgfVUXjHjOqj+nQucCY=";
-  };
-
-  buildInputs = [ postgresql ];
-
-  installPhase = ''
-    install -D -t $out/lib *${postgresql.dlSuffix}
-    install -D -t $out/share/postgresql/extension *.control
-    install -D -t $out/share/postgresql/extension *.sql
-  '';
-
-  meta = with lib; {
-    description = "Hypothetical Indexes for PostgreSQL";
-    homepage = "https://hypopg.readthedocs.io";
-    license = licenses.postgresql;
-    platforms = postgresql.meta.platforms;
-    maintainers = with maintainers; [ bbigras ];
-  };
-}
diff --git a/pkgs/servers/sql/postgresql/ext/jsonb_deep_sum.nix b/pkgs/servers/sql/postgresql/ext/jsonb_deep_sum.nix
deleted file mode 100644
index 092212aa3de0..000000000000
--- a/pkgs/servers/sql/postgresql/ext/jsonb_deep_sum.nix
+++ /dev/null
@@ -1,31 +0,0 @@
-{ lib, stdenv, fetchFromGitHub, postgresql }:
-
-stdenv.mkDerivation rec {
-  pname = "jsonb_deep_sum";
-  version = "unstable-2021-12-24";
-
-  src = fetchFromGitHub {
-    owner = "furstenheim";
-    repo = "jsonb_deep_sum";
-    rev = "d9c69aa6b7da860e5522a9426467e67cb787980c";
-    sha256 = "sha256-W1wNILAwTAjFPezq+grdRMA59KEnMZDz69n9xQUqdc0=";
-  };
-
-  buildInputs = [ postgresql ];
-
-  installPhase = ''
-    mkdir -p $out/{lib,share/postgresql/extension}
-
-    cp *${postgresql.dlSuffix} $out/lib
-    cp *.sql     $out/share/postgresql/extension
-    cp *.control $out/share/postgresql/extension
-  '';
-
-  meta = with lib; {
-    description = "PostgreSQL extension to easily add jsonb numeric";
-    homepage = "https://github.com/furstenheim/jsonb_deep_sum";
-    maintainers = with maintainers; [ _1000101 ];
-    platforms = postgresql.meta.platforms;
-    license = licenses.mit;
-  };
-}
diff --git a/pkgs/servers/sql/postgresql/ext/lantern.nix b/pkgs/servers/sql/postgresql/ext/lantern.nix
deleted file mode 100644
index bd5f1098f8d6..000000000000
--- a/pkgs/servers/sql/postgresql/ext/lantern.nix
+++ /dev/null
@@ -1,79 +0,0 @@
-{ lib
-, stdenv
-, cmake
-, fetchFromGitHub
-, postgresql
-, postgresqlTestHook
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "lantern";
-  version = "0.2.1";
-
-  src = fetchFromGitHub {
-    owner = "lanterndata";
-    repo = "lantern";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-UP3txEBBJV/iOOBDVpRCrsoiAp6QEOHTomlLmbeTQdU=";
-    fetchSubmodules = true;
-  };
-
-  nativeBuildInputs = [
-    cmake
-  ];
-
-  buildInputs = [
-    postgresql
-  ];
-
-  installPhase = ''
-    runHook preInstall
-
-    install -D -t $out/lib lantern${postgresql.dlSuffix}
-    install -D -t $out/share/postgresql/extension lantern-*.sql
-    install -D -t $out/share/postgresql/extension lantern.control
-
-    runHook postInstall
-  '';
-
-  cmakeFlags = [
-    "-DBUILD_FOR_DISTRIBUTING=ON"
-  ];
-
-  passthru.tests.extension = stdenv.mkDerivation {
-    name = "lantern-pg-test";
-    dontUnpack = true;
-    doCheck = true;
-    buildInputs = [ postgresqlTestHook ];
-    nativeCheckInputs = [ (postgresql.withPackages (_: [ finalAttrs.finalPackage ])) ];
-    postgresqlTestUserOptions = "LOGIN SUPERUSER";
-    passAsFile = [ "sql" ];
-    sql = ''
-      CREATE EXTENSION lantern;
-
-      CREATE TABLE small_world (id integer, vector real[3]);
-      INSERT INTO small_world (id, vector) VALUES (0, '{0,0,0}'), (1, '{0,0,1}');
-
-      CREATE INDEX ON small_world USING hnsw (vector dist_l2sq_ops)
-      WITH (M=2, ef_construction=10, ef=4, dim=3);
-    '';
-    failureHook = "postgresqlStop";
-    checkPhase = ''
-      runHook preCheck
-      psql -a -v ON_ERROR_STOP=1 -f $sqlPath
-      runHook postCheck
-    '';
-    installPhase = "touch $out";
-  };
-
-  meta = with lib; {
-    description = "PostgreSQL vector database extension for building AI applications";
-    homepage = "https://lantern.dev/";
-    changelog = "https://github.com/lanterndata/lantern/blob/${finalAttrs.src.rev}/CHANGELOG.md";
-    license = licenses.bsl11;
-    maintainers = [ maintainers.marsam ];
-    platforms = postgresql.meta.platforms;
-    # error: use of undeclared identifier 'aligned_alloc'
-    broken = stdenv.isDarwin && lib.versionOlder stdenv.hostPlatform.darwinMinVersion "10.13";
-  };
-})
diff --git a/pkgs/servers/sql/postgresql/ext/periods.nix b/pkgs/servers/sql/postgresql/ext/periods.nix
deleted file mode 100644
index 422d6ddaf2b3..000000000000
--- a/pkgs/servers/sql/postgresql/ext/periods.nix
+++ /dev/null
@@ -1,29 +0,0 @@
-{ lib, stdenv, fetchFromGitHub, postgresql }:
-
-stdenv.mkDerivation rec {
-  pname = "periods";
-  version = "1.2.2";
-
-  src = fetchFromGitHub {
-    owner = "xocolatl";
-    repo = pname;
-    rev = "v${version}";
-    sha256 = "sha256-ezt+MtDqPM8OmJCD6oQTS644l+XHZoxuivq0PUIXOY8=";
-  };
-
-  buildInputs = [ postgresql ];
-
-  installPhase = ''
-    install -D -t $out/lib *${postgresql.dlSuffix}
-    install -D -t $out/share/postgresql/extension *.sql
-    install -D -t $out/share/postgresql/extension *.control
-  '';
-
-  meta = with lib; {
-    description = "PostgreSQL extension implementing SQL standard functionality for PERIODs and SYSTEM VERSIONING";
-    homepage = "https://github.com/xocolatl/periods";
-    maintainers = with maintainers; [ ivan ];
-    platforms = postgresql.meta.platforms;
-    license = licenses.postgresql;
-  };
-}
diff --git a/pkgs/servers/sql/postgresql/ext/pg_auto_failover.nix b/pkgs/servers/sql/postgresql/ext/pg_auto_failover.nix
deleted file mode 100644
index ad3c6895b2ae..000000000000
--- a/pkgs/servers/sql/postgresql/ext/pg_auto_failover.nix
+++ /dev/null
@@ -1,31 +0,0 @@
-{ lib, stdenv, fetchFromGitHub, postgresql, openssl, zlib, readline, libkrb5, libxcrypt }:
-
-stdenv.mkDerivation rec {
-  pname = "pg_auto_failover";
-  version = "2.1";
-
-  src = fetchFromGitHub {
-    owner = "citusdata";
-    repo = pname;
-    rev = "v${version}";
-    sha256 = "sha256-OIWykfFbVskrkPG/zSmZtZjc+W956KSfIzK7f5QOqpI=";
-  };
-
-  buildInputs = postgresql.buildInputs ++ [ postgresql ];
-
-  installPhase = ''
-    install -D -t $out/bin src/bin/pg_autoctl/pg_autoctl
-    install -D -t $out/lib src/monitor/pgautofailover.so
-    install -D -t $out/share/postgresql/extension src/monitor/*.sql
-    install -D -t $out/share/postgresql/extension src/monitor/pgautofailover.control
-  '';
-
-  meta = with lib; {
-    description = "PostgreSQL extension and service for automated failover and high-availability";
-    homepage = "https://github.com/citusdata/pg_auto_failover";
-    changelog = "https://github.com/citusdata/pg_auto_failover/blob/v${version}/CHANGELOG.md";
-    maintainers = [ maintainers.marsam ];
-    platforms = postgresql.meta.platforms;
-    license = licenses.postgresql;
-  };
-}
diff --git a/pkgs/servers/sql/postgresql/ext/pg_bigm.nix b/pkgs/servers/sql/postgresql/ext/pg_bigm.nix
deleted file mode 100644
index dcd23a0949bb..000000000000
--- a/pkgs/servers/sql/postgresql/ext/pg_bigm.nix
+++ /dev/null
@@ -1,39 +0,0 @@
-{ lib, stdenv, fetchFromGitHub, fetchpatch, postgresql }:
-
-stdenv.mkDerivation rec {
-  pname = "pg_bigm";
-  version = "1.2-20200228";
-
-  src = fetchFromGitHub {
-    owner = "pgbigm";
-    repo = "pg_bigm";
-    rev = "v${version}";
-    hash = "sha256-3lspEglVWzEUTiRIWqW0DpQe8gDn9R/RxsWuI9znYc8=";
-  };
-
-  patches = [
-    # Fix compatiblity with PostgreSQL 16. Remove with the next release.
-    (fetchpatch {
-      url = "https://github.com/pgbigm/pg_bigm/commit/2a9d783c52a1d7a2eb414da6f091f6035da76edf.patch";
-      hash = "sha256-LuMpSUPnT8cPChQfA9sJEKP4aGpsbN5crfTKLnDzMN8=";
-    })
-  ];
-
-  buildInputs = [ postgresql ];
-
-  makeFlags = [ "USE_PGXS=1" ];
-
-  installPhase = ''
-    install -D -t $out/lib pg_bigm${postgresql.dlSuffix}
-    install -D -t $out/share/postgresql/extension *.sql
-    install -D -t $out/share/postgresql/extension *.control
-  '';
-
-  meta = with lib; {
-    description = "Text similarity measurement and index searching based on bigrams";
-    homepage = "https://pgbigm.osdn.jp/";
-    maintainers = [ maintainers.marsam ];
-    platforms = postgresql.meta.platforms;
-    license = licenses.postgresql;
-  };
-}
diff --git a/pkgs/servers/sql/postgresql/ext/pg_cron.nix b/pkgs/servers/sql/postgresql/ext/pg_cron.nix
deleted file mode 100644
index 02c6e6435ae7..000000000000
--- a/pkgs/servers/sql/postgresql/ext/pg_cron.nix
+++ /dev/null
@@ -1,32 +0,0 @@
-{ lib, stdenv, fetchFromGitHub, postgresql }:
-
-stdenv.mkDerivation rec {
-  pname = "pg_cron";
-  version = "1.6.2";
-
-  buildInputs = [ postgresql ];
-
-  src = fetchFromGitHub {
-    owner  = "citusdata";
-    repo   = pname;
-    rev    = "v${version}";
-    hash   = "sha256-/dD1gX0+RRsBFIjSV9TVk+ppPw0Jrzssl+rRZ2qAp4w=";
-  };
-
-  installPhase = ''
-    mkdir -p $out/{lib,share/postgresql/extension}
-
-    cp *${postgresql.dlSuffix} $out/lib
-    cp *.sql     $out/share/postgresql/extension
-    cp *.control $out/share/postgresql/extension
-  '';
-
-  meta = with lib; {
-    description = "Run Cron jobs through PostgreSQL";
-    homepage    = "https://github.com/citusdata/pg_cron";
-    changelog   = "https://github.com/citusdata/pg_cron/raw/v${version}/CHANGELOG.md";
-    maintainers = with maintainers; [ thoughtpolice ];
-    platforms   = postgresql.meta.platforms;
-    license     = licenses.postgresql;
-  };
-}
diff --git a/pkgs/servers/sql/postgresql/ext/pg_ed25519.nix b/pkgs/servers/sql/postgresql/ext/pg_ed25519.nix
deleted file mode 100644
index 010f8f819da9..000000000000
--- a/pkgs/servers/sql/postgresql/ext/pg_ed25519.nix
+++ /dev/null
@@ -1,32 +0,0 @@
-{ lib, stdenv, fetchFromGitLab, postgresql }:
-
-stdenv.mkDerivation rec {
-  pname = "pg_ed25519";
-  version = "0.2";
-  src = fetchFromGitLab {
-    owner = "dwagin";
-    repo = "pg_ed25519";
-    rev = version;
-    sha256 = "16w3qx3wj81bzfhydl2pjhn8b1jak6h7ja9wq1kc626g0siggqi0";
-  };
-
-  buildInputs = [ postgresql ];
-
-  installPhase = ''
-    mkdir -p $out/bin    # For buildEnv to setup proper symlinks. See #22653
-    mkdir -p $out/{lib,share/postgresql/extension}
-
-    cp *.so      $out/lib
-    cp *.sql     $out/share/postgresql/extension
-    cp *.control $out/share/postgresql/extension
-  '';
-
-  meta = with lib; {
-    description = "PostgreSQL extension for signing and verifying ed25519 signatures";
-    homepage = "https://gitlab.com/dwagin/pg_ed25519";
-    maintainers = [ maintainers.renzo ];
-    platforms = postgresql.meta.platforms;
-    license = licenses.mit;
-  };
-}
-
diff --git a/pkgs/servers/sql/postgresql/ext/pg_embedding.nix b/pkgs/servers/sql/postgresql/ext/pg_embedding.nix
deleted file mode 100644
index e858d6f0c5d0..000000000000
--- a/pkgs/servers/sql/postgresql/ext/pg_embedding.nix
+++ /dev/null
@@ -1,29 +0,0 @@
-{ lib, stdenv, fetchFromGitHub, postgresql }:
-
-stdenv.mkDerivation rec {
-  pname = "pg_embedding";
-  version = "0.3.6";
-
-  src = fetchFromGitHub {
-    owner = "neondatabase";
-    repo = pname;
-    rev = version;
-    hash = "sha256-NTBxsQB8mR7e/CWwkCEyDiYhi3Nxl/aKgRBwqc0THcI=";
-  };
-
-  buildInputs = [ postgresql ];
-
-  installPhase = ''
-    install -D -t $out/lib *.so
-    install -D -t $out/share/postgresql/extension *.sql
-    install -D -t $out/share/postgresql/extension *.control
-  '';
-
-  meta = with lib; {
-    description = "PostgreSQL extension implementing the HNSW algorithm for vector similarity search";
-    homepage = "https://github.com/neondatabase/pg_embedding";
-    maintainers = with maintainers; [ ivan ];
-    platforms = postgresql.meta.platforms;
-    license = licenses.asl20;
-  };
-}
diff --git a/pkgs/servers/sql/postgresql/ext/pg_hint_plan.nix b/pkgs/servers/sql/postgresql/ext/pg_hint_plan.nix
deleted file mode 100644
index afc5b9fe6506..000000000000
--- a/pkgs/servers/sql/postgresql/ext/pg_hint_plan.nix
+++ /dev/null
@@ -1,58 +0,0 @@
-{ lib, stdenv, fetchFromGitHub, postgresql }:
-
-let
-  source = {
-    "16" = {
-      version = "1.6.0";
-      hash = "sha256-lg7N0QblluTgtNo1tGZjirNJSyQXtcAEs9Jqd3zx0Sg=";
-    };
-    "15" = {
-      version = "1.5.1";
-      hash = "sha256-o8Hepf/Mc1ClRTLZ6PBdqU4jSdlz+ijVgl2vJKmIc6M=";
-    };
-    "14" = {
-      version = "1.4.2";
-      hash = "sha256-nGyKcNY57RdQdZKSaBPk2/YbT0Annz1ZevH0lKswdhA=";
-    };
-    "13" = {
-      version = "1.3.9";
-      hash = "sha256-KGcHDwk8CgNHPZARfLBfS8r7TRCP9LPjT+m4fNSnnW0=";
-    };
-    "12" = {
-      version = "1.3.9";
-      hash = "sha256-64/dlm6e4flCxMQ8efsxfKSlja+Tko0zsghTgLatN+Y=";
-    };
-  }.${lib.versions.major postgresql.version} or (throw "Source for pg_hint_plan is not available for ${postgresql.version}");
-in
-stdenv.mkDerivation {
-  pname = "pg_hint_plan";
-  inherit (source) version;
-
-  src = fetchFromGitHub {
-    owner = "ossc-db";
-    repo = "pg_hint_plan";
-    rev = "REL${lib.versions.major postgresql.version}_${builtins.replaceStrings ["."] ["_"] source.version}";
-    inherit (source) hash;
-  };
-
-  postPatch = lib.optionalString (lib.versionOlder postgresql.version "14") ''
-    # https://github.com/ossc-db/pg_hint_plan/commit/e9e564ad59b8bd4a03e0f13b95b5122712e573e6
-    substituteInPlace Makefile --replace "LDFLAGS+=-Wl,--build-id" ""
-  '';
-
-  buildInputs = [ postgresql ];
-
-  installPhase = ''
-    install -D -t $out/lib pg_hint_plan${postgresql.dlSuffix}
-    install -D -t $out/share/postgresql/extension *.sql
-    install -D -t $out/share/postgresql/extension *.control
-  '';
-
-  meta = with lib; {
-    description = "Extension to tweak PostgreSQL execution plans using so-called 'hints' in SQL comments";
-    homepage = "https://github.com/ossc-db/pg_hint_plan";
-    maintainers = with maintainers; [ _1000101 ];
-    platforms = postgresql.meta.platforms;
-    license = licenses.bsd3;
-  };
-}
diff --git a/pkgs/servers/sql/postgresql/ext/pg_hll.nix b/pkgs/servers/sql/postgresql/ext/pg_hll.nix
deleted file mode 100644
index a60601aef569..000000000000
--- a/pkgs/servers/sql/postgresql/ext/pg_hll.nix
+++ /dev/null
@@ -1,30 +0,0 @@
-{ lib, stdenv, fetchFromGitHub, postgresql }:
-
-stdenv.mkDerivation rec {
-  pname = "pg_hll";
-  version = "2.18";
-
-  buildInputs = [ postgresql ];
-
-  src = fetchFromGitHub {
-    owner  = "citusdata";
-    repo   = "postgresql-hll";
-    rev    = "refs/tags/v${version}";
-    hash   = "sha256-Latdxph1Ura8yKEokEjalJ+/GY+pAKOT3GXjuLprj6c=";
-  };
-
-  installPhase = ''
-    install -D -t $out/lib hll${postgresql.dlSuffix}
-    install -D -t $out/share/postgresql/extension *.sql
-    install -D -t $out/share/postgresql/extension *.control
- '';
-
-  meta = with lib; {
-    description = "HyperLogLog for PostgreSQL";
-    homepage    = "https://github.com/citusdata/postgresql-hll";
-    changelog   = "https://github.com/citusdata/postgresql-hll/blob/v${version}/CHANGELOG.md";
-    maintainers = with maintainers; [ thoughtpolice ];
-    platforms   = postgresql.meta.platforms;
-    license     = licenses.asl20;
-  };
-}
diff --git a/pkgs/servers/sql/postgresql/ext/pg_ivm.nix b/pkgs/servers/sql/postgresql/ext/pg_ivm.nix
deleted file mode 100644
index 46c01251d503..000000000000
--- a/pkgs/servers/sql/postgresql/ext/pg_ivm.nix
+++ /dev/null
@@ -1,31 +0,0 @@
-{ lib, stdenv, fetchFromGitHub, postgresql }:
-
-stdenv.mkDerivation rec {
-  pname = "pg_ivm";
-  version = "1.8";
-
-  src = fetchFromGitHub {
-    owner = "sraoss";
-    repo = pname;
-    rev = "v${version}";
-    hash = "sha256-HncWX3jx9sEvxGGMMZ9QT4tDQ4JYbkNrFw2aZHgCVE8=";
-  };
-
-  buildInputs = [ postgresql ];
-
-  installPhase = ''
-    install -D -t $out/lib pg_ivm${postgresql.dlSuffix}
-    install -D -t $out/share/postgresql/extension *.sql
-    install -D -t $out/share/postgresql/extension *.control
-  '';
-
-  meta = with lib; {
-    description = "Materialized views with IVM (Incremental View Maintenance) for PostgreSQL";
-    homepage = "https://github.com/sraoss/pg_ivm";
-    changelog = "https://github.com/sraoss/pg_ivm/releases/tag/v${version}";
-    maintainers = with maintainers; [ ivan ];
-    platforms = postgresql.meta.platforms;
-    license = licenses.postgresql;
-    broken = versionOlder postgresql.version "13";
-  };
-}
diff --git a/pkgs/servers/sql/postgresql/ext/pg_net.nix b/pkgs/servers/sql/postgresql/ext/pg_net.nix
deleted file mode 100644
index a86f53eeef05..000000000000
--- a/pkgs/servers/sql/postgresql/ext/pg_net.nix
+++ /dev/null
@@ -1,34 +0,0 @@
-{ lib, stdenv, fetchFromGitHub, curl, postgresql }:
-
-stdenv.mkDerivation rec {
-  pname = "pg_net";
-  version = "0.8.0";
-
-  buildInputs = [ curl postgresql ];
-
-  src = fetchFromGitHub {
-    owner  = "supabase";
-    repo   = pname;
-    rev    = "refs/tags/v${version}";
-    hash   = "sha256-ZPsRPWV1G3lMM2mT+H139Wvgoy8QnmeUbzEnGeDJmZA=";
-  };
-
-  env.NIX_CFLAGS_COMPILE = "-Wno-error";
-
-  installPhase = ''
-    mkdir -p $out/{lib,share/postgresql/extension}
-
-    cp *${postgresql.dlSuffix} $out/lib
-    cp sql/*.sql $out/share/postgresql/extension
-    cp *.control $out/share/postgresql/extension
-  '';
-
-  meta = with lib; {
-    description = "Async networking for Postgres";
-    homepage    = "https://github.com/supabase/pg_net";
-    changelog   = "https://github.com/supabase/pg_net/releases/tag/v${version}";
-    maintainers = with maintainers; [ thoughtpolice ];
-    platforms   = postgresql.meta.platforms;
-    license     = licenses.postgresql;
-  };
-}
diff --git a/pkgs/servers/sql/postgresql/ext/pg_partman.nix b/pkgs/servers/sql/postgresql/ext/pg_partman.nix
deleted file mode 100644
index 10e899f810d0..000000000000
--- a/pkgs/servers/sql/postgresql/ext/pg_partman.nix
+++ /dev/null
@@ -1,34 +0,0 @@
-{ lib, stdenv, fetchFromGitHub, postgresql }:
-
-stdenv.mkDerivation rec {
-  pname = "pg_partman";
-  version = "5.0.1";
-
-  buildInputs = [ postgresql ];
-
-  src = fetchFromGitHub {
-    owner  = "pgpartman";
-    repo   = pname;
-    rev    = "refs/tags/v${version}";
-    sha256 = "sha256-sJODpyRgqpeg/Lb584wNgCCFRaH22ELcbof1bA612aw=";
-  };
-
-  installPhase = ''
-    mkdir -p $out/{lib,share/postgresql/extension}
-
-    cp src/*${postgresql.dlSuffix} $out/lib
-    cp updates/*     $out/share/postgresql/extension
-    cp -r sql/*      $out/share/postgresql/extension
-    cp *.control     $out/share/postgresql/extension
-  '';
-
-  meta = with lib; {
-    description = "Partition management extension for PostgreSQL";
-    homepage    = "https://github.com/pgpartman/pg_partman";
-    changelog   = "https://github.com/pgpartman/pg_partman/blob/v${version}/CHANGELOG.md";
-    maintainers = with maintainers; [ ggpeti ];
-    platforms   = postgresql.meta.platforms;
-    license     = licenses.postgresql;
-    broken      = versionOlder postgresql.version "14";
-  };
-}
diff --git a/pkgs/servers/sql/postgresql/ext/pg_rational.nix b/pkgs/servers/sql/postgresql/ext/pg_rational.nix
deleted file mode 100644
index df80ea49a541..000000000000
--- a/pkgs/servers/sql/postgresql/ext/pg_rational.nix
+++ /dev/null
@@ -1,39 +0,0 @@
-{ stdenv
-, fetchFromGitHub
-, lib
-, postgresql
-}:
-
-stdenv.mkDerivation rec {
-  pname = "pg_rational";
-  version = "0.0.2";
-
-  src = fetchFromGitHub {
-    owner  = "begriffs";
-    repo   = "pg_rational";
-    rev    = "v${version}";
-    sha256 = "sha256-Sp5wuX2nP3KGyWw7MFa11rI1CPIKIWBt8nvBSsASIEw=";
-  };
-
-  buildInputs = [ postgresql ];
-
-  installPhase = ''
-    runHook preInstall
-
-    mkdir -p $out/{lib,share/postgresql/extension}
-
-    cp *${postgresql.dlSuffix} $out/lib
-    cp *.sql     $out/share/postgresql/extension
-    cp *.control $out/share/postgresql/extension
-
-    runHook postInstall
-  '';
-
-  meta = with lib; {
-    description = "Precise fractional arithmetic for PostgreSQL";
-    homepage    = "https://github.com/begriffs/pg_rational";
-    maintainers = with maintainers; [ netcrns ];
-    platforms   = postgresql.meta.platforms;
-    license     = licenses.mit;
-  };
-}
diff --git a/pkgs/servers/sql/postgresql/ext/pg_relusage.nix b/pkgs/servers/sql/postgresql/ext/pg_relusage.nix
deleted file mode 100644
index 1fe9fd3cac87..000000000000
--- a/pkgs/servers/sql/postgresql/ext/pg_relusage.nix
+++ /dev/null
@@ -1,29 +0,0 @@
-{ lib, stdenv, fetchFromGitHub, postgresql }:
-
-stdenv.mkDerivation rec {
-  pname = "pg_relusage";
-  version = "0.0.1";
-
-  buildInputs = [ postgresql ];
-
-  src = fetchFromGitHub {
-    owner  = "adept";
-    repo   = pname;
-    rev    = "refs/tags/${version}";
-    sha256 = "8hJNjQ9MaBk3J9a73l+yQMwMW/F2N8vr5PO2o+5GvYs=";
-  };
-
-  installPhase = ''
-    install -D -t $out/lib *${postgresql.dlSuffix}
-    install -D -t $out/share/postgresql/extension *.sql
-    install -D -t $out/share/postgresql/extension *.control
-  '';
-
-  meta = with lib; {
-    description = "pg_relusage extension for PostgreSQL: discover and log the relations used in your statements";
-    homepage    = "https://github.com/adept/pg_relusage";
-    maintainers = with maintainers; [ thenonameguy ];
-    platforms   = postgresql.meta.platforms;
-    license     = licenses.postgresql;
-  };
-}
diff --git a/pkgs/servers/sql/postgresql/ext/pg_repack.nix b/pkgs/servers/sql/postgresql/ext/pg_repack.nix
deleted file mode 100644
index c265ae39ca46..000000000000
--- a/pkgs/servers/sql/postgresql/ext/pg_repack.nix
+++ /dev/null
@@ -1,66 +0,0 @@
-{ lib
-, stdenv
-, fetchFromGitHub
-, openssl
-, postgresql
-, postgresqlTestHook
-, readline
-, testers
-, zlib
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "pg_repack";
-  version = "1.5.0";
-
-  buildInputs = postgresql.buildInputs ++ [ postgresql ];
-
-  src = fetchFromGitHub {
-    owner = "reorg";
-    repo = "pg_repack";
-    rev = "ver_${finalAttrs.version}";
-    sha256 = "sha256-do80phyMxwcRIkYyUt9z02z7byNQhK+pbSaCUmzG+4c=";
-  };
-
-  installPhase = ''
-    install -D bin/pg_repack -t $out/bin/
-    install -D lib/pg_repack${postgresql.dlSuffix} -t $out/lib/
-    install -D lib/{pg_repack--${finalAttrs.version}.sql,pg_repack.control} -t $out/share/postgresql/extension
-  '';
-
-  passthru.tests = {
-    version = testers.testVersion {
-      package = finalAttrs.finalPackage;
-    };
-    extension = stdenv.mkDerivation {
-      name = "plpgsql-check-test";
-      dontUnpack = true;
-      doCheck = true;
-      buildInputs = [ postgresqlTestHook ];
-      nativeCheckInputs = [ (postgresql.withPackages (ps: [ ps.pg_repack ])) ];
-      postgresqlTestUserOptions = "LOGIN SUPERUSER";
-      failureHook = "postgresqlStop";
-      checkPhase = ''
-        runHook preCheck
-        psql -a -v ON_ERROR_STOP=1 -c "CREATE EXTENSION pg_repack;"
-        runHook postCheck
-      '';
-      installPhase = "touch $out";
-    };
-  };
-
-  meta = with lib; {
-    description = "Reorganize tables in PostgreSQL databases with minimal locks";
-    longDescription = ''
-      pg_repack is a PostgreSQL extension which lets you remove bloat from tables and indexes, and optionally restore
-      the physical order of clustered indexes. Unlike CLUSTER and VACUUM FULL it works online, without holding an
-      exclusive lock on the processed tables during processing. pg_repack is efficient to boot,
-      with performance comparable to using CLUSTER directly.
-    '';
-    homepage = "https://github.com/reorg/pg_repack";
-    license = licenses.bsd3;
-    maintainers = with maintainers; [ danbst ];
-    inherit (postgresql.meta) platforms;
-    mainProgram = "pg_repack";
-  };
-})
diff --git a/pkgs/servers/sql/postgresql/ext/pg_safeupdate.nix b/pkgs/servers/sql/postgresql/ext/pg_safeupdate.nix
deleted file mode 100644
index 4c601896b45b..000000000000
--- a/pkgs/servers/sql/postgresql/ext/pg_safeupdate.nix
+++ /dev/null
@@ -1,28 +0,0 @@
-{ lib, stdenv, fetchFromGitHub, postgresql }:
-
-stdenv.mkDerivation rec {
-  pname = "pg-safeupdate";
-  version = "1.5";
-
-  buildInputs = [ postgresql ];
-
-  src = fetchFromGitHub {
-    owner  = "eradman";
-    repo   = pname;
-    rev    = version;
-    sha256 = "sha256-RRSpkWLFuif+6RCncnsb1NnjKnIIRY9KgebKkjCN5cs=";
-  };
-
-  installPhase = ''
-    install -D safeupdate${postgresql.dlSuffix} -t $out/lib
-  '';
-
-  meta = with lib; {
-    description = "A simple extension to PostgreSQL that requires criteria for UPDATE and DELETE";
-    homepage    = "https://github.com/eradman/pg-safeupdate";
-    changelog   = "https://github.com/eradman/pg-safeupdate/raw/${src.rev}/NEWS";
-    platforms   = postgresql.meta.platforms;
-    license     = licenses.postgresql;
-    broken      = versionOlder postgresql.version "14";
-  };
-}
diff --git a/pkgs/servers/sql/postgresql/ext/pg_similarity.nix b/pkgs/servers/sql/postgresql/ext/pg_similarity.nix
deleted file mode 100644
index 227ea8357861..000000000000
--- a/pkgs/servers/sql/postgresql/ext/pg_similarity.nix
+++ /dev/null
@@ -1,32 +0,0 @@
-{ stdenv, lib, fetchFromGitHub, gcc, postgresql }:
-
-stdenv.mkDerivation {
-
-  pname = "pg_similarity";
-  version = "1.0";
-  src = fetchFromGitHub {
-    owner = "eulerto";
-    repo = "pg_similarity";
-    rev = "be1a8b08c8716e59b89982557da9ea68cdf868c5";
-    sha256 = "1z4v4r2yccdr8kz3935fnk1bc5vj0qj0apscldyap4wxlyi89xim";
-  };
-
-  buildInputs = [ postgresql gcc ];
-  buildPhase = "USE_PGXS=1 make";
-  installPhase = ''
-    install -D pg_similarity${postgresql.dlSuffix} -t $out/lib/
-    install -D ./{pg_similarity--unpackaged--1.0.sql,pg_similarity--1.0.sql,pg_similarity.control} -t $out/share/postgresql/extension
-  '';
-
-  meta = {
-    description = "An extension to support similarity queries on PostgreSQL";
-    longDescription = ''
-       pg_similarity is an extension to support similarity queries on PostgreSQL. The implementation
-       is tightly integrated in the RDBMS in the sense that it defines operators so instead of the traditional
-       operators (= and <>) you can use ~~~ and ~!~ (any of these operators represents a similarity function).
-    '';
-    platforms = postgresql.meta.platforms;
-    license = lib.licenses.gpl2;
-    maintainers = with lib.maintainers; [ danbst ];
-  };
-}
diff --git a/pkgs/servers/sql/postgresql/ext/pg_squeeze.nix b/pkgs/servers/sql/postgresql/ext/pg_squeeze.nix
deleted file mode 100644
index c9f32f634888..000000000000
--- a/pkgs/servers/sql/postgresql/ext/pg_squeeze.nix
+++ /dev/null
@@ -1,67 +0,0 @@
-{ lib, stdenv, fetchFromGitHub, postgresql, postgresqlTestHook }:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "pg_squeeze";
-  version = "1.6.2";
-
-  src = fetchFromGitHub {
-    owner = "cybertec-postgresql";
-    repo = "pg_squeeze";
-    rev = "REL${builtins.replaceStrings ["."] ["_"] finalAttrs.version}";
-    hash = "sha256-YS13iIpQ4NJe0N6bRVa2RDxEMwEzBc2mjNYM5/Vqjn8=";
-  };
-
-  buildInputs = [
-    postgresql
-  ];
-
-  installPhase = ''
-    runHook preInstall
-
-    install -D -t $out/lib pg_squeeze${postgresql.dlSuffix}
-    install -D -t $out/share/postgresql/extension pg_squeeze-*.sql
-    install -D -t $out/share/postgresql/extension pg_squeeze.control
-
-    runHook postInstall
-  '';
-
-  passthru.tests.extension = stdenv.mkDerivation {
-    name = "pg_squeeze-test";
-    dontUnpack = true;
-    doCheck = true;
-    nativeCheckInputs = [ postgresqlTestHook (postgresql.withPackages (_: [ finalAttrs.finalPackage ])) ];
-    failureHook = "postgresqlStop";
-    postgresqlTestUserOptions = "LOGIN SUPERUSER";
-    postgresqlExtraSettings = ''
-      wal_level = logical
-      shared_preload_libraries = 'pg_squeeze'
-    '';
-    passAsFile = [ "sql" ];
-    sql = ''
-      CREATE EXTENSION pg_squeeze;
-
-      SELECT squeeze.start_worker();
-
-      CREATE TABLE a(i int PRIMARY KEY, j int);
-      INSERT INTO a(i, j) SELECT x, x FROM generate_series(1, 20) AS g(x);
-      INSERT INTO squeeze.tables (tabschema, tabname, schedule)
-      VALUES ('public', 'a', ('{30}', '{22}', NULL, NULL, '{3, 5}'));
-      SELECT squeeze.squeeze_table('public', 'a', NULL, NULL, NULL);
-    '';
-    checkPhase = ''
-      runHook preCheck
-      psql -a -v ON_ERROR_STOP=1 -f $sqlPath
-      runHook postCheck
-    '';
-    installPhase = "touch $out";
-  };
-
-  meta = with lib; {
-    description = "A PostgreSQL extension for automatic bloat cleanup";
-    homepage = "https://github.com/cybertec-postgresql/pg_squeeze";
-    changelog = "https://github.com/cybertec-postgresql/pg_squeeze/blob/${finalAttrs.src.rev}/NEWS";
-    license = licenses.mit;
-    maintainers = [ maintainers.marsam ];
-    platforms = postgresql.meta.platforms;
-  };
-})
diff --git a/pkgs/servers/sql/postgresql/ext/pg_topn.nix b/pkgs/servers/sql/postgresql/ext/pg_topn.nix
deleted file mode 100644
index 2a11417c9083..000000000000
--- a/pkgs/servers/sql/postgresql/ext/pg_topn.nix
+++ /dev/null
@@ -1,32 +0,0 @@
-{ lib, stdenv, fetchFromGitHub, postgresql }:
-
-stdenv.mkDerivation rec {
-  pname = "pg_topn";
-  version = "2.6.0";
-
-  buildInputs = [ postgresql ];
-
-  src = fetchFromGitHub {
-    owner  = "citusdata";
-    repo   = "postgresql-topn";
-    rev    = "refs/tags/v${version}";
-    sha256 = "sha256-kq3P+a9NWLKN/CsISGHfInbeL4ex4KIeDhTKyyN7FVE=";
-  };
-
-  installPhase = ''
-    mkdir -p $out/{lib,share/postgresql/extension}
-
-    cp *${postgresql.dlSuffix} $out/lib
-    cp *.sql     $out/share/postgresql/extension
-    cp *.control $out/share/postgresql/extension
-  '';
-
-  meta = with lib; {
-    description = "Efficient querying of 'top values' for PostgreSQL";
-    homepage    = "https://github.com/citusdata/postgresql-topn";
-    changelog   = "https://github.com/citusdata/postgresql-topn/raw/v${version}/CHANGELOG.md";
-    maintainers = with maintainers; [ thoughtpolice ];
-    platforms   = postgresql.meta.platforms;
-    license     = licenses.agpl3Only;
-  };
-}
diff --git a/pkgs/servers/sql/postgresql/ext/pg_uuidv7.nix b/pkgs/servers/sql/postgresql/ext/pg_uuidv7.nix
deleted file mode 100644
index 7abeba5adda1..000000000000
--- a/pkgs/servers/sql/postgresql/ext/pg_uuidv7.nix
+++ /dev/null
@@ -1,34 +0,0 @@
-{ lib
-, stdenv
-, fetchFromGitHub
-, postgresql
-}:
-
-stdenv.mkDerivation rec {
-  pname = "pg_uuidv7";
-  version = "1.4.1";
-
-  buildInputs = [ postgresql ];
-
-  src = fetchFromGitHub {
-    owner = "fboulnois";
-    repo = "pg_uuidv7";
-    rev = "v${version}";
-    hash = "sha256-1qEsDCcULceMqvR3DIC5rOfpzn2PYbFGq0H8p2+9GR4=";
-  };
-
-  installPhase = ''
-      install -D -t $out/lib pg_uuidv7${postgresql.dlSuffix}
-      install -D {sql/pg_uuidv7--${lib.versions.majorMinor version}.sql,pg_uuidv7.control} -t $out/share/postgresql/extension
-  '';
-
-  meta = with lib; {
-    description = "A tiny Postgres extension to create version 7 UUIDs";
-    homepage = "https://github.com/fboulnois/pg_uuidv7";
-    changelog = "https://github.com/fboulnois/pg_uuidv7/blob/main/CHANGELOG.md";
-    maintainers = with maintainers; [ gaelreyrol ];
-    platforms = postgresql.meta.platforms;
-    license = licenses.mpl20;
-    broken = versionOlder postgresql.version "13";
-  };
-}
diff --git a/pkgs/servers/sql/postgresql/ext/pgaudit.nix b/pkgs/servers/sql/postgresql/ext/pgaudit.nix
deleted file mode 100644
index f4c03d611f50..000000000000
--- a/pkgs/servers/sql/postgresql/ext/pgaudit.nix
+++ /dev/null
@@ -1,56 +0,0 @@
-{ lib, stdenv, fetchFromGitHub, libkrb5, openssl, postgresql }:
-
-let
-  source = {
-    "16" = {
-      version = "16.0";
-      hash = "sha256-8+tGOl1U5y9Zgu+9O5UDDE4bec4B0JC/BQ6GLhHzQzc=";
-    };
-    "15" = {
-      version = "1.7.0";
-      hash = "sha256-8pShPr4HJaJQPjW1iPJIpj3CutTx8Tgr+rOqoXtgCcw=";
-    };
-    "14" = {
-      version = "1.6.2";
-      hash = "sha256-Bl7Jk2B0deZUDiI391vk4nilwuVGHd1wuaQRSCoA3Mk=";
-    };
-    "13" = {
-      version = "1.5.2";
-      hash = "sha256-fyf2Ym0fAAXjc28iFCGDEftPAyDLXmEgi/0DaTJJiIg=";
-    };
-    "12" = {
-      version = "1.4.3";
-      hash = "sha256-c8/xUFIHalu2bMCs57DeylK0oW0VnQwmUCpdp+tYqk4=";
-    };
-  }.${lib.versions.major postgresql.version} or (throw "Source for pgaudit is not available for ${postgresql.version}");
-in
-stdenv.mkDerivation {
-  pname = "pgaudit";
-  inherit (source) version;
-
-  src = fetchFromGitHub {
-    owner = "pgaudit";
-    repo = "pgaudit";
-    rev = source.version;
-    hash = source.hash;
-  };
-
-  buildInputs = [ libkrb5 openssl postgresql ];
-
-  makeFlags = [ "USE_PGXS=1" ];
-
-  installPhase = ''
-    install -D -t $out/lib pgaudit${postgresql.dlSuffix}
-    install -D -t $out/share/postgresql/extension *.sql
-    install -D -t $out/share/postgresql/extension *.control
-  '';
-
-  meta = with lib; {
-    description = "Open Source PostgreSQL Audit Logging";
-    homepage = "https://github.com/pgaudit/pgaudit";
-    changelog = "https://github.com/pgaudit/pgaudit/releases/tag/${source.version}";
-    maintainers = with maintainers; [ idontgetoutmuch ];
-    platforms = postgresql.meta.platforms;
-    license = licenses.postgresql;
-  };
-}
diff --git a/pkgs/servers/sql/postgresql/ext/pgjwt.nix b/pkgs/servers/sql/postgresql/ext/pgjwt.nix
deleted file mode 100644
index 2b6ee2edaf85..000000000000
--- a/pkgs/servers/sql/postgresql/ext/pgjwt.nix
+++ /dev/null
@@ -1,31 +0,0 @@
-{ lib, stdenv, fetchFromGitHub, postgresql, unstableGitUpdater }:
-
-stdenv.mkDerivation {
-  pname = "pgjwt";
-  version = "unstable-2023-03-02";
-
-  src = fetchFromGitHub {
-    owner  = "michelp";
-    repo   = "pgjwt";
-    rev    = "f3d82fd30151e754e19ce5d6a06c71c20689ce3d";
-    sha256 = "sha256-nDZEDf5+sFc1HDcG2eBNQj+kGcdAYRXJseKi9oww+JU=";
-  };
-
-  dontBuild = true;
-  installPhase = ''
-    mkdir -p $out/share/postgresql/extension
-    cp pg*sql *.control $out/share/postgresql/extension
-  '';
-
-  passthru.updateScript = unstableGitUpdater { };
-
-  meta = with lib; {
-    description = "PostgreSQL implementation of JSON Web Tokens";
-    longDescription = ''
-      sign() and verify() functions to create and verify JSON Web Tokens.
-    '';
-    license = licenses.mit;
-    platforms = postgresql.meta.platforms;
-    maintainers = with maintainers; [spinus];
-  };
-}
diff --git a/pkgs/servers/sql/postgresql/ext/pgroonga.nix b/pkgs/servers/sql/postgresql/ext/pgroonga.nix
deleted file mode 100644
index 28303612fef3..000000000000
--- a/pkgs/servers/sql/postgresql/ext/pgroonga.nix
+++ /dev/null
@@ -1,44 +0,0 @@
-{ lib, stdenv, fetchurl, pkg-config, postgresql, msgpack-c, groonga }:
-
-stdenv.mkDerivation rec {
-  pname = "pgroonga";
-  version = "3.1.8";
-
-  src = fetchurl {
-    url = "https://packages.groonga.org/source/${pname}/${pname}-${version}.tar.gz";
-    hash = "sha256-Wjh0NJK6IfcI30R7HKCsB87/lxXZYEqiMD9t2nldCW4=";
-  };
-
-  nativeBuildInputs = [ pkg-config ];
-  buildInputs = [ postgresql msgpack-c groonga ];
-
-  makeFlags = [
-    "HAVE_MSGPACK=1"
-    "MSGPACK_PACKAGE_NAME=msgpack-c"
-  ];
-
-  installPhase = ''
-    install -D pgroonga${postgresql.dlSuffix} -t $out/lib/
-    install -D pgroonga.control -t $out/share/postgresql/extension
-    install -D data/pgroonga-*.sql -t $out/share/postgresql/extension
-
-    install -D pgroonga_database${postgresql.dlSuffix} -t $out/lib/
-    install -D pgroonga_database.control -t $out/share/postgresql/extension
-    install -D data/pgroonga_database-*.sql -t $out/share/postgresql/extension
-  '';
-
-  meta = with lib; {
-    description = "A PostgreSQL extension to use Groonga as the index";
-    longDescription = ''
-      PGroonga is a PostgreSQL extension to use Groonga as the index.
-      PostgreSQL supports full text search against languages that use only alphabet and digit.
-      It means that PostgreSQL doesn't support full text search against Japanese, Chinese and so on.
-      You can use super fast full text search feature against all languages by installing PGroonga into your PostgreSQL.
-    '';
-    homepage = "https://pgroonga.github.io/";
-    changelog = "https://github.com/pgroonga/pgroonga/releases/tag/${version}";
-    license = licenses.postgresql;
-    platforms = postgresql.meta.platforms;
-    maintainers = with maintainers; [ DerTim1 ];
-  };
-}
diff --git a/pkgs/servers/sql/postgresql/ext/pgrouting.nix b/pkgs/servers/sql/postgresql/ext/pgrouting.nix
deleted file mode 100644
index 323f8a4ec090..000000000000
--- a/pkgs/servers/sql/postgresql/ext/pgrouting.nix
+++ /dev/null
@@ -1,31 +0,0 @@
-{ lib, stdenv, fetchFromGitHub, postgresql, perl, cmake, boost }:
-
-stdenv.mkDerivation rec {
-  pname = "pgrouting";
-  version = "3.6.1";
-
-  nativeBuildInputs = [ cmake perl ];
-  buildInputs = [ postgresql boost ];
-
-  src = fetchFromGitHub {
-    owner  = "pgRouting";
-    repo   = pname;
-    rev    = "v${version}";
-    hash   = "sha256-DyrBVGBLUkg0ODuHV3mCkyod2/hEtpZfLSvnrEQObaI=";
-  };
-
-  installPhase = ''
-    install -D lib/*.so                        -t $out/lib
-    install -D sql/pgrouting--${version}.sql   -t $out/share/postgresql/extension
-    install -D sql/common/pgrouting.control    -t $out/share/postgresql/extension
-  '';
-
-  meta = with lib; {
-    description = "A PostgreSQL/PostGIS extension that provides geospatial routing functionality";
-    homepage    = "https://pgrouting.org/";
-    changelog   = "https://github.com/pgRouting/pgrouting/releases/tag/v${version}";
-    maintainers = with maintainers; teams.geospatial.members ++ [ steve-chavez ];
-    platforms   = postgresql.meta.platforms;
-    license     = licenses.gpl2Plus;
-  };
-}
diff --git a/pkgs/servers/sql/postgresql/ext/pgsodium.nix b/pkgs/servers/sql/postgresql/ext/pgsodium.nix
deleted file mode 100644
index 4057fd78fee8..000000000000
--- a/pkgs/servers/sql/postgresql/ext/pgsodium.nix
+++ /dev/null
@@ -1,73 +0,0 @@
-{ lib
-, stdenv
-, fetchFromGitHub
-, libsodium
-, postgresql
-, postgresqlTestHook
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "pgsodium";
-  version = "3.1.9";
-
-  src = fetchFromGitHub {
-    owner = "michelp";
-    repo = "pgsodium";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-Y8xL3PxF1GQV1JIgolMI1e8oGcUvWAgrPv84om7wKP8=";
-  };
-
-  buildInputs = [
-    libsodium
-    postgresql
-  ];
-
-  installPhase = ''
-    runHook preInstall
-
-    install -D -t $out/lib pgsodium${postgresql.dlSuffix}
-    install -D -t $out/share/postgresql/extension sql/pgsodium-*.sql
-    install -D -t $out/share/postgresql/extension pgsodium.control
-
-    install -D -t $out/share/pgsodium/getkey_scripts getkey_scripts/*
-    ln -s $out/share/pgsodium/getkey_scripts/pgsodium_getkey_urandom.sh $out/share/postgresql/extension/pgsodium_getkey
-
-    runHook postInstall
-  '';
-
-  passthru.tests.extension = stdenv.mkDerivation {
-    name = "pgsodium-test";
-    dontUnpack = true;
-    doCheck = true;
-    nativeCheckInputs = [ postgresqlTestHook (postgresql.withPackages (_: [ finalAttrs.finalPackage ])) ];
-    failureHook = "postgresqlStop";
-    postgresqlTestUserOptions = "LOGIN SUPERUSER";
-    postgresqlExtraSettings = ''
-      shared_preload_libraries=pgsodium
-    '';
-    passAsFile = [ "sql" ];
-    sql = ''
-      CREATE EXTENSION pgsodium;
-
-      SELECT pgsodium.version();
-      SELECT pgsodium.crypto_auth_keygen();
-      SELECT pgsodium.randombytes_random() FROM generate_series(0, 5);
-      SELECT * FROM pgsodium.crypto_box_new_keypair();
-    '';
-    checkPhase = ''
-      runHook preCheck
-      psql -a -v ON_ERROR_STOP=1 -f $sqlPath
-      runHook postCheck
-    '';
-    installPhase = "touch $out";
-  };
-
-  meta = with lib; {
-    description = "Modern cryptography for PostgreSQL using libsodium";
-    homepage = "https://github.com/michelp/pgsodium";
-    changelog = "https://github.com/michelp/pgsodium/releases/tag/v${finalAttrs.version}";
-    license = licenses.postgresql;
-    maintainers = [ maintainers.marsam ];
-    platforms = postgresql.meta.platforms;
-  };
-})
diff --git a/pkgs/servers/sql/postgresql/ext/pgsql-http.nix b/pkgs/servers/sql/postgresql/ext/pgsql-http.nix
deleted file mode 100644
index f2fc5a329f87..000000000000
--- a/pkgs/servers/sql/postgresql/ext/pgsql-http.nix
+++ /dev/null
@@ -1,30 +0,0 @@
-{ lib, stdenv, fetchFromGitHub, curl, postgresql }:
-
-stdenv.mkDerivation rec {
-  pname = "pgsql-http";
-  version = "1.6.0";
-
-  src = fetchFromGitHub {
-    owner = "pramsey";
-    repo = "pgsql-http";
-    rev = "v${version}";
-    hash = "sha256-CPHfx7vhWfxkXsoKTzyFuTt47BPMvzi/pi1leGcuD60=";
-  };
-
-  buildInputs = [ curl postgresql ];
-
-  installPhase = ''
-    install -D -t $out/lib *${postgresql.dlSuffix}
-    install -D -t $out/share/postgresql/extension *.sql
-    install -D -t $out/share/postgresql/extension *.control
-  '';
-
-  meta = with lib; {
-    description = "HTTP client for PostgreSQL, retrieve a web page from inside the database";
-    homepage = "https://github.com/pramsey/pgsql-http";
-    changelog = "https://github.com/pramsey/pgsql-http/releases/tag/v${version}";
-    maintainers = [ maintainers.marsam ];
-    platforms = postgresql.meta.platforms;
-    license = licenses.mit;
-  };
-}
diff --git a/pkgs/servers/sql/postgresql/ext/pgtap.nix b/pkgs/servers/sql/postgresql/ext/pgtap.nix
deleted file mode 100644
index f1514e1ae8d3..000000000000
--- a/pkgs/servers/sql/postgresql/ext/pgtap.nix
+++ /dev/null
@@ -1,65 +0,0 @@
-{ lib
-, stdenv
-, fetchFromGitHub
-, perl
-, perlPackages
-, postgresql
-, postgresqlTestHook
-, which
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "pgtap";
-  version = "1.3.2";
-
-  src = fetchFromGitHub {
-    owner = "theory";
-    repo = "pgtap";
-    rev = "v${finalAttrs.version}";
-    sha256 = "sha256-jPfYp94mZenKctCW+3tyyvdgVKW6TDsG1/dbBlHK3vE=";
-  };
-
-  nativeBuildInputs = [ postgresql perl perlPackages.TAPParserSourceHandlerpgTAP which ];
-
-  installPhase = ''
-    install -D {sql/pgtap--${finalAttrs.version}.sql,pgtap.control} -t $out/share/postgresql/extension
-  '';
-
-  passthru.tests.extension = stdenv.mkDerivation {
-    name = "pgtap-test";
-    dontUnpack = true;
-    doCheck = true;
-    nativeCheckInputs = [ postgresqlTestHook (postgresql.withPackages (_: [ finalAttrs.finalPackage ])) ];
-    passAsFile = [ "sql" ];
-    sql = ''
-      CREATE EXTENSION pgtap;
-
-      BEGIN;
-      SELECT plan(1);
-      SELECT pass('Test passed');
-      SELECT * FROM finish();
-      ROLLBACK;
-    '';
-    failureHook = "postgresqlStop";
-    checkPhase = ''
-      runHook preCheck
-      psql -a -v ON_ERROR_STOP=1 -f $sqlPath
-      runHook postCheck
-    '';
-    installPhase = "touch $out";
-  };
-
-  meta = with lib; {
-    description = "A unit testing framework for PostgreSQL";
-    longDescription = ''
-      pgTAP is a unit testing framework for PostgreSQL written in PL/pgSQL and PL/SQL.
-      It includes a comprehensive collection of TAP-emitting assertion functions,
-      as well as the ability to integrate with other TAP-emitting test frameworks.
-      It can also be used in the xUnit testing style.
-    '';
-    maintainers = with maintainers; [ willibutz ];
-    homepage = "https://pgtap.org";
-    inherit (postgresql.meta) platforms;
-    license = licenses.mit;
-  };
-})
diff --git a/pkgs/servers/sql/postgresql/ext/pgvector.nix b/pkgs/servers/sql/postgresql/ext/pgvector.nix
deleted file mode 100644
index e30e59d9da93..000000000000
--- a/pkgs/servers/sql/postgresql/ext/pgvector.nix
+++ /dev/null
@@ -1,30 +0,0 @@
-{ lib, stdenv, fetchFromGitHub, postgresql }:
-
-stdenv.mkDerivation rec {
-  pname = "pgvector";
-  version = "0.6.1";
-
-  src = fetchFromGitHub {
-    owner = "pgvector";
-    repo = "pgvector";
-    rev = "v${version}";
-    hash = "sha256-NS9iNgrVnoqmAIXd4sJFnPISQvYYl8YQ84bnLjpChx4=";
-  };
-
-  buildInputs = [ postgresql ];
-
-  installPhase = ''
-    install -D -t $out/lib vector${postgresql.dlSuffix}
-    install -D -t $out/share/postgresql/extension sql/vector-*.sql
-    install -D -t $out/share/postgresql/extension vector.control
-  '';
-
-  meta = with lib; {
-    description = "Open-source vector similarity search for PostgreSQL";
-    homepage = "https://github.com/pgvector/pgvector";
-    changelog = "https://github.com/pgvector/pgvector/raw/v${version}/CHANGELOG.md";
-    license = licenses.postgresql;
-    platforms = postgresql.meta.platforms;
-    maintainers = [ maintainers.marsam ];
-  };
-}
diff --git a/pkgs/servers/sql/postgresql/ext/plpgsql_check.nix b/pkgs/servers/sql/postgresql/ext/plpgsql_check.nix
deleted file mode 100644
index ac6f0e948722..000000000000
--- a/pkgs/servers/sql/postgresql/ext/plpgsql_check.nix
+++ /dev/null
@@ -1,46 +0,0 @@
-{ lib, stdenv, fetchFromGitHub, postgresql, postgresqlTestHook }:
-
-stdenv.mkDerivation rec {
-  pname = "plpgsql-check";
-  version = "2.7.4";
-
-  src = fetchFromGitHub {
-    owner = "okbob";
-    repo = "plpgsql_check";
-    rev = "v${version}";
-    hash = "sha256-qPYH6i8XJZVH+5zM/gozf+0Kts/Tzv6fRWkayGEe+5U=";
-  };
-
-  buildInputs = [ postgresql ];
-
-  installPhase = ''
-    install -D -t $out/lib *${postgresql.dlSuffix}
-    install -D -t $out/share/postgresql/extension *.sql
-    install -D -t $out/share/postgresql/extension *.control
-  '';
-
-  passthru.tests.extension = stdenv.mkDerivation {
-    name = "plpgsql-check-test";
-    dontUnpack = true;
-    doCheck = true;
-    buildInputs = [ postgresqlTestHook ];
-    nativeCheckInputs = [ (postgresql.withPackages (ps: [ ps.plpgsql_check ])) ];
-    postgresqlTestUserOptions = "LOGIN SUPERUSER";
-    failureHook = "postgresqlStop";
-    checkPhase = ''
-      runHook preCheck
-      psql -a -v ON_ERROR_STOP=1 -c "CREATE EXTENSION plpgsql_check;"
-      runHook postCheck
-    '';
-    installPhase = "touch $out";
-  };
-
-  meta = with lib; {
-    description = "Linter tool for language PL/pgSQL";
-    homepage = "https://github.com/okbob/plpgsql_check";
-    changelog = "https://github.com/okbob/plpgsql_check/releases/tag/v${version}";
-    platforms = postgresql.meta.platforms;
-    license = licenses.mit;
-    maintainers = [ maintainers.marsam ];
-  };
-}
diff --git a/pkgs/servers/sql/postgresql/ext/plr.nix b/pkgs/servers/sql/postgresql/ext/plr.nix
deleted file mode 100644
index 1800b424716f..000000000000
--- a/pkgs/servers/sql/postgresql/ext/plr.nix
+++ /dev/null
@@ -1,31 +0,0 @@
-{ lib, stdenv, fetchFromGitHub, pkg-config, R, postgresql }:
-
-stdenv.mkDerivation rec {
-  pname = "plr";
-  version = "8.4.6";
-
-  src = fetchFromGitHub {
-    owner = "postgres-plr";
-    repo = "plr";
-    rev = "REL${builtins.replaceStrings ["."] ["_"] version}";
-    sha256 = "sha256-c+wKWL66pulihVQnhdbzivrZOMD1/FfOpb+vFoHgqVg=";
-  };
-
-  nativeBuildInputs = [ pkg-config ];
-  buildInputs = [ R postgresql ];
-  preBuild = ''
-    export USE_PGXS=1
-  '';
-  installPhase = ''
-    install -D plr${postgresql.dlSuffix} -t $out/lib/
-    install -D {plr--*.sql,plr.control} -t $out/share/postgresql/extension
-  '';
-
-  meta = with lib; {
-    description = "PL/R - R Procedural Language for PostgreSQL";
-    homepage = "https://github.com/postgres-plr/plr";
-    maintainers = with maintainers; [ qoelet ];
-    platforms = postgresql.meta.platforms;
-    license = licenses.gpl2Only;
-  };
-}
diff --git a/pkgs/servers/sql/postgresql/ext/plv8/0001-build-Allow-using-V8-from-system.patch b/pkgs/servers/sql/postgresql/ext/plv8/0001-build-Allow-using-V8-from-system.patch
deleted file mode 100644
index 05f607911f20..000000000000
--- a/pkgs/servers/sql/postgresql/ext/plv8/0001-build-Allow-using-V8-from-system.patch
+++ /dev/null
@@ -1,47 +0,0 @@
-diff --git a/Makefile b/Makefile
-index 38879cc..6e78eeb 100644
---- a/Makefile
-+++ b/Makefile
-@@ -20,6 +20,7 @@ OBJS = $(SRCS:.cc=.o)
- MODULE_big = plv8-$(PLV8_VERSION)
- EXTENSION = plv8
- PLV8_DATA = plv8.control plv8--$(PLV8_VERSION).sql
-+USE_SYSTEM_V8 = 0
- 
- 
- # Platform detection
-@@ -41,6 +42,7 @@ PGXS := $(shell $(PG_CONFIG) --pgxs)
- PG_VERSION_NUM := $(shell cat `$(PG_CONFIG) --includedir-server`/pg_config*.h \
- 		   | perl -ne 'print $$1 and exit if /PG_VERSION_NUM\s+(\d+)/')
- 
-+ifeq ($(USE_SYSTEM_V8),0)
- AUTOV8_DIR = build/v8
- AUTOV8_OUT = build/v8/out.gn/obj
- AUTOV8_STATIC_LIBS = -lv8_libplatform -lv8_libbase
-@@ -66,6 +68,7 @@ v8:
- 	make -f Makefiles/Makefile.macos v8
- endif
- endif
-+endif
- 
- # enable direct jsonb conversion by default
- CCFLAGS += -DJSONB_DIRECT_CONVERSION
-@@ -83,6 +86,7 @@ ifdef BIGINT_GRACEFUL
- endif
- 
- 
-+ifeq ($(USE_SYSTEM_V8),0)
- # We're gonna build static link.  Rip it out after include Makefile
- SHLIB_LINK := $(filter-out -lv8, $(SHLIB_LINK))
- 
-@@ -101,6 +105,7 @@ else
- 		SHLIB_LINK += -lrt -std=c++14 
- 	endif
- endif
-+endif
- 
- DATA = $(PLV8_DATA)
- ifndef DISABLE_DIALECT
--- 
-2.37.3
-
diff --git a/pkgs/servers/sql/postgresql/ext/plv8/default.nix b/pkgs/servers/sql/postgresql/ext/plv8/default.nix
deleted file mode 100644
index 241aa610c8f9..000000000000
--- a/pkgs/servers/sql/postgresql/ext/plv8/default.nix
+++ /dev/null
@@ -1,143 +0,0 @@
-{ stdenv
-, lib
-, fetchFromGitHub
-, v8
-, perl
-, postgresql
-# For test
-, runCommand
-, coreutils
-, gnugrep
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "plv8";
-  version = "3.1.10";
-
-  src = fetchFromGitHub {
-    owner = "plv8";
-    repo = "plv8";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-g1A/XPC0dX2360Gzvmo9/FSQnM6Wt2K4eR0pH0p9fz4=";
-  };
-
-  patches = [
-    # Allow building with system v8.
-    # https://github.com/plv8/plv8/pull/505 (rejected)
-    ./0001-build-Allow-using-V8-from-system.patch
-  ];
-
-  nativeBuildInputs = [
-    perl
-  ];
-
-  buildInputs = [
-    v8
-    postgresql
-  ];
-
-  buildFlags = [ "all" ];
-
-  makeFlags = [
-    # Nixpkgs build a v8 monolith instead of separate v8_libplatform.
-    "USE_SYSTEM_V8=1"
-    "SHLIB_LINK=-lv8"
-    "V8_OUTDIR=${v8}/lib"
-  ];
-
-  installFlags = [
-    # PGXS only supports installing to postgresql prefix so we need to redirect this
-    "DESTDIR=${placeholder "out"}"
-  ];
-
-  # No configure script.
-  dontConfigure = true;
-
-  postPatch = ''
-    patchShebangs ./generate_upgrade.sh
-    # https://github.com/plv8/plv8/pull/506
-    substituteInPlace generate_upgrade.sh \
-      --replace " 2.3.10 " " 2.3.10 2.3.11 2.3.12 2.3.13 2.3.14 2.3.15 "
-  '';
-
-  postInstall = ''
-    # Move the redirected to proper directory.
-    # There appear to be no references to the install directories
-    # so changing them does not cause issues.
-    mv "$out/nix/store"/*/* "$out"
-    rmdir "$out/nix/store"/* "$out/nix/store" "$out/nix"
-  '';
-
-  passthru = {
-    tests =
-      let
-        postgresqlWithSelf = postgresql.withPackages (_: [
-          finalAttrs.finalPackage
-        ]);
-      in {
-        smoke = runCommand "plv8-smoke-test" {} ''
-          export PATH=${lib.makeBinPath [
-            postgresqlWithSelf
-            coreutils
-            gnugrep
-          ]}
-          db="$PWD/testdb"
-          initdb "$db"
-          postgres -k "$db" -D "$db" &
-          pid="$!"
-
-          for i in $(seq 1 100); do
-            if psql -h "$db" -d postgres -c "" 2>/dev/null; then
-              break
-            elif ! kill -0 "$pid"; then
-              exit 1
-            else
-              sleep 0.1
-            fi
-          done
-
-          psql -h "$db" -d postgres -c 'CREATE EXTENSION plv8; DO $$ plv8.elog(NOTICE, plv8.version); $$ LANGUAGE plv8;' 2> "$out"
-          grep -q "${finalAttrs.version}" "$out"
-          kill -0 "$pid"
-        '';
-
-        regression = stdenv.mkDerivation {
-          name = "plv8-regression";
-          inherit (finalAttrs) src patches nativeBuildInputs buildInputs dontConfigure;
-
-          buildPhase = ''
-            runHook preBuild
-
-            # The regression tests need to be run in the order specified in the Makefile.
-            echo -e "include Makefile\nprint_regress_files:\n\t@echo \$(REGRESS)" > Makefile.regress
-            REGRESS_TESTS=$(make -f Makefile.regress print_regress_files)
-
-            ${postgresql}/lib/pgxs/src/test/regress/pg_regress \
-              --bindir='${postgresqlWithSelf}/bin' \
-              --temp-instance=regress-instance \
-              --dbname=contrib_regression \
-              $REGRESS_TESTS
-
-            runHook postBuild
-          '';
-
-          installPhase = ''
-            runHook preInstall
-
-            touch "$out"
-
-            runHook postInstall
-          '';
-        };
-      };
-  };
-
-  meta = with lib; {
-    description = "V8 Engine Javascript Procedural Language add-on for PostgreSQL";
-    homepage = "https://plv8.github.io/";
-    maintainers = with maintainers; [ marsam ];
-    platforms = [ "x86_64-linux" "aarch64-linux" ];
-    license = licenses.postgresql;
-    broken = postgresql.jitSupport;
-  };
-})
diff --git a/pkgs/servers/sql/postgresql/ext/postgis.nix b/pkgs/servers/sql/postgresql/ext/postgis.nix
deleted file mode 100644
index 87333fe97504..000000000000
--- a/pkgs/servers/sql/postgresql/ext/postgis.nix
+++ /dev/null
@@ -1,87 +0,0 @@
-{ fetchurl
-, lib, stdenv
-, perl
-, libxml2
-, postgresql
-, geos
-, proj
-, gdalMinimal
-, json_c
-, pkg-config
-, file
-, protobufc
-, libiconv
-, pcre2
-, nixosTests
-}:
-
-let
-  gdal = gdalMinimal;
-in
-stdenv.mkDerivation rec {
-  pname = "postgis";
-  version = "3.4.2";
-
-  outputs = [ "out" "doc" ];
-
-  src = fetchurl {
-    url = "https://download.osgeo.org/postgis/source/postgis-${version}.tar.gz";
-    sha256 = "sha256-yMh0wAukqYSocDCva/lUSCFQIGCtRz1clvHU0INcWJI=";
-  };
-
-  buildInputs = [ libxml2 postgresql geos proj gdal json_c protobufc pcre2.dev ]
-                ++ lib.optional stdenv.isDarwin libiconv;
-  nativeBuildInputs = [ perl pkg-config ] ++ lib.optional postgresql.jitSupport postgresql.llvm;
-  dontDisableStatic = true;
-
-  # postgis config directory assumes /include /lib from the same root for json-c library
-  NIX_LDFLAGS = "-L${lib.getLib json_c}/lib"
-    # Work around https://github.com/NixOS/nixpkgs/issues/166205.
-    + lib.optionalString (stdenv.cc.isClang && stdenv.cc.libcxx != null) " -l${stdenv.cc.libcxx.cxxabi.libName}";
-
-
-  preConfigure = ''
-    sed -i 's@/usr/bin/file@${file}/bin/file@' configure
-    configureFlags="--datadir=$out/share/postgresql --datarootdir=$out/share/postgresql --bindir=$out/bin --docdir=$doc/share/doc/${pname} --with-gdalconfig=${gdal}/bin/gdal-config --with-jsondir=${json_c.dev} --disable-extension-upgrades-install"
-
-    makeFlags="PERL=${perl}/bin/perl datadir=$out/share/postgresql pkglibdir=$out/lib bindir=$out/bin docdir=$doc/share/doc/${pname}"
-  '';
-  postConfigure = ''
-    sed -i "s|@mkdir -p \$(DESTDIR)\$(PGSQL_BINDIR)||g ;
-            s|\$(DESTDIR)\$(PGSQL_BINDIR)|$prefix/bin|g
-            " \
-        "raster/loader/Makefile";
-    sed -i "s|\$(DESTDIR)\$(PGSQL_BINDIR)|$prefix/bin|g
-            " \
-        "raster/scripts/python/Makefile";
-    mkdir -p $out/bin
-
-    # postgis' build system assumes it is being installed to the same place as postgresql, and looks
-    # for the postgres binary relative to $PREFIX. We gently support this system using an illusion.
-    ln -s ${postgresql}/bin/postgres $out/bin/postgres
-  '';
-
-  # create aliases for all commands adding version information
-  postInstall = ''
-    # Teardown the illusory postgres used for building; see postConfigure.
-    rm $out/bin/postgres
-
-    for prog in $out/bin/*; do # */
-      ln -s $prog $prog-${version}
-    done
-
-    mkdir -p $doc/share/doc/postgis
-    mv doc/* $doc/share/doc/postgis/
-  '';
-
-  passthru.tests.postgis = nixosTests.postgis;
-
-  meta = with lib; {
-    description = "Geographic Objects for PostgreSQL";
-    homepage = "https://postgis.net/";
-    changelog = "https://git.osgeo.org/gitea/postgis/postgis/raw/tag/${version}/NEWS";
-    license = licenses.gpl2;
-    maintainers = with maintainers; teams.geospatial.members ++ [ marcweber ];
-    inherit (postgresql.meta) platforms;
-  };
-}
diff --git a/pkgs/servers/sql/postgresql/ext/promscale_extension.nix b/pkgs/servers/sql/postgresql/ext/promscale_extension.nix
deleted file mode 100644
index 80de9315d985..000000000000
--- a/pkgs/servers/sql/postgresql/ext/promscale_extension.nix
+++ /dev/null
@@ -1,59 +0,0 @@
-{ lib
-, fetchFromGitHub
-, fetchpatch
-, buildPgxExtension
-, postgresql
-, stdenv
-, nixosTests
-}:
-
-buildPgxExtension rec {
-  inherit postgresql;
-
-  pname = "promscale_extension";
-  version = "0.8.0";
-
-  src = fetchFromGitHub {
-    owner = "timescale";
-    repo = "promscale_extension";
-    rev = version;
-    sha256 = "sha256-vyEfQMGguHrHYdBEEmbev29L2uCa/4xL9DpGIniUwfI=";
-  };
-
-  cargoSha256 = "sha256-VK9DObkg4trcGUXxxISCd0zqU3vc1Qt6NxqpgKIARCQ=";
-
-  cargoPatches = [
-    # there is a duplicate definition in the lock file which fails to build with buildRustPackage
-    (fetchpatch {
-      name = "cargo-vendor.patch";
-      url = "https://github.com/timescale/promscale_extension/commit/3048bd959430e9abc2c1d5c772ab6b4fc1dc6a95.patch";
-      hash = "sha256-xTk4Ml8GN06QlJdrvAdVK21r30ZR/S83y5A5jJPdOw4=";
-    })
-  ];
-
-  preBuild = ''
-    patchShebangs create-upgrade-symlinks.sh extract-extension-version.sh
-    ## Hack to boostrap the build because some pgx commands require this file. It gets re-generated later.
-    cp templates/promscale.control ./promscale.control
-  '';
-  postInstall = ''
-    ln -s $out/lib/promscale-${version}.so $out/lib/promscale.so
-  '';
-  passthru.tests = {
-    promscale = nixosTests.promscale;
-  };
-
-  # tests take really long
-  doCheck = false;
-
-  meta = with lib; {
-    description = "Promscale is an open source observability backend for metrics and traces powered by SQL";
-    homepage = "https://github.com/timescale/promscale_extension";
-    maintainers = with maintainers; [ anpin ];
-    platforms = postgresql.meta.platforms;
-    license = licenses.unfree;
-
-    # as it needs to be used with timescaledb, simply use the condition from there
-    broken = versionAtLeast postgresql.version "15";
-  };
-}
diff --git a/pkgs/servers/sql/postgresql/ext/repmgr.nix b/pkgs/servers/sql/postgresql/ext/repmgr.nix
deleted file mode 100644
index e4e8c5afdb24..000000000000
--- a/pkgs/servers/sql/postgresql/ext/repmgr.nix
+++ /dev/null
@@ -1,46 +0,0 @@
-{ lib
-, stdenv
-, fetchFromGitHub
-, postgresql
-, openssl
-, zlib
-, readline
-, flex
-, curl
-, json_c
-, libxcrypt
-}:
-
-stdenv.mkDerivation rec {
-  pname = "repmgr";
-  version = "5.4.1";
-
-  src = fetchFromGitHub {
-    owner = "EnterpriseDB";
-    repo = "repmgr";
-    rev = "v${version}";
-    sha256 = "sha256-OaEoP1BajVW9dt8On9Ppf8IXmAk47HHv8zKw3WlsLHw=";
-  };
-
-  nativeBuildInputs = [ flex ];
-
-  buildInputs = postgresql.buildInputs ++ [ postgresql curl json_c ];
-
-  installPhase = ''
-    mkdir -p $out/{bin,lib,share/postgresql/extension}
-
-    cp repmgr{,d} $out/bin
-    cp *${postgresql.dlSuffix} $out/lib
-    cp *.sql      $out/share/postgresql/extension
-    cp *.control  $out/share/postgresql/extension
-  '';
-
-  meta = with lib; {
-    homepage = "https://repmgr.org/";
-    description = "Replication manager for PostgreSQL cluster";
-    license = licenses.postgresql;
-    platforms = postgresql.meta.platforms;
-    maintainers = with maintainers; [ zimbatm ];
-  };
-}
-
diff --git a/pkgs/servers/sql/postgresql/ext/rum.nix b/pkgs/servers/sql/postgresql/ext/rum.nix
deleted file mode 100644
index 0fb6635529ae..000000000000
--- a/pkgs/servers/sql/postgresql/ext/rum.nix
+++ /dev/null
@@ -1,31 +0,0 @@
-{ lib, stdenv, fetchFromGitHub, postgresql }:
-
-stdenv.mkDerivation rec {
-  pname = "rum";
-  version = "1.3.13";
-
-  src = fetchFromGitHub {
-    owner = "postgrespro";
-    repo = "rum";
-    rev = version;
-    hash = "sha256-yy2xeDnk3fENN+En0st4mv60nZlqPafIzwf68jwJ5fE=";
-  };
-
-  buildInputs = [ postgresql ];
-
-  makeFlags = [ "USE_PGXS=1" ];
-
-  installPhase = ''
-    install -D -t $out/lib *${postgresql.dlSuffix}
-    install -D -t $out/share/postgresql/extension *.control
-    install -D -t $out/share/postgresql/extension *.sql
-  '';
-
-  meta = with lib; {
-    description = "Full text search index method for PostgreSQL";
-    homepage = "https://github.com/postgrespro/rum";
-    license = licenses.postgresql;
-    platforms = postgresql.meta.platforms;
-    maintainers = with maintainers; [ DeeUnderscore ];
-  };
-}
diff --git a/pkgs/servers/sql/postgresql/ext/smlar.nix b/pkgs/servers/sql/postgresql/ext/smlar.nix
deleted file mode 100644
index 3bbd19b862fd..000000000000
--- a/pkgs/servers/sql/postgresql/ext/smlar.nix
+++ /dev/null
@@ -1,30 +0,0 @@
-{ lib, stdenv, fetchgit, postgresql }:
-
-stdenv.mkDerivation rec {
-  pname = "smlar-unstable";
-  version = "2021-11-08";
-
-  src = fetchgit {
-    url = "git://sigaev.ru/smlar.git";
-    rev = "f2522d5f20a46a3605a761d34a3aefcdffb94e71";
-    sha256 = "sha256-AC6w7uYw0OW70pQpWbK1A3rkCnMvTJzTCAdFiY3rO7A=";
-  };
-
-  buildInputs = [ postgresql ];
-
-  makeFlags = [ "USE_PGXS=1" ];
-
-  installPhase = ''
-    install -D -t $out/lib *.so
-    install -D -t $out/share/postgresql/extension *.sql
-    install -D -t $out/share/postgresql/extension *.control
-  '';
-
-  meta = with lib; {
-    description = "Compute similary of any one-dimensional arrays";
-    homepage = "http://sigaev.ru/git/gitweb.cgi?p=smlar.git";
-    platforms = postgresql.meta.platforms;
-    license = licenses.bsd2;
-    maintainers = [ maintainers.marsam ];
-  };
-}
diff --git a/pkgs/servers/sql/postgresql/ext/tds_fdw.nix b/pkgs/servers/sql/postgresql/ext/tds_fdw.nix
deleted file mode 100644
index 9986f2131f30..000000000000
--- a/pkgs/servers/sql/postgresql/ext/tds_fdw.nix
+++ /dev/null
@@ -1,33 +0,0 @@
-{ lib, stdenv, fetchFromGitHub, postgresql, freetds, unstableGitUpdater }:
-
-stdenv.mkDerivation rec {
-  pname = "tds_fdw";
-  # Move to stable version when it's released.
-  version = "unstable-2024-02-10";
-
-  buildInputs = [ postgresql freetds ];
-
-  src = fetchFromGitHub {
-    owner  = "tds-fdw";
-    repo   = "tds_fdw";
-    rev    = "f78bd38955d01d3ca357b90717588ec2f90b4991";
-    hash   = "sha256-3J8wzk0YIxRPhALd5PgVW000hzQw3r4rTrnqg9uB/Bo=";
-  };
-
-  installPhase = ''
-    version="$(sed -En "s,^default_version *= *'([^']*)'.*,\1,p" tds_fdw.control)"
-    install -D tds_fdw${postgresql.dlSuffix} -t $out/lib
-    install -D sql/tds_fdw.sql    "$out/share/postgresql/extension/tds_fdw--$version.sql"
-    install -D tds_fdw.control -t $out/share/postgresql/extension
-  '';
-
-  passthru.updateScript = unstableGitUpdater { };
-
-  meta = with lib; {
-    description = "A PostgreSQL foreign data wrapper to connect to TDS databases (Sybase and Microsoft SQL Server)";
-    homepage    = "https://github.com/tds-fdw/tds_fdw";
-    maintainers = [ maintainers.steve-chavez ];
-    platforms   = postgresql.meta.platforms;
-    license     = licenses.postgresql;
-  };
-}
diff --git a/pkgs/servers/sql/postgresql/ext/temporal_tables.nix b/pkgs/servers/sql/postgresql/ext/temporal_tables.nix
deleted file mode 100644
index cb401829b242..000000000000
--- a/pkgs/servers/sql/postgresql/ext/temporal_tables.nix
+++ /dev/null
@@ -1,29 +0,0 @@
-{ lib, stdenv, fetchFromGitHub, postgresql }:
-
-stdenv.mkDerivation rec {
-  pname = "temporal_tables";
-  version = "1.2.2";
-
-  buildInputs = [ postgresql ];
-
-  src = fetchFromGitHub {
-    owner  = "arkhipov";
-    repo   = "temporal_tables";
-    rev    = "v${version}";
-    sha256 = "sha256-7+DCSPAPhsokWDq/5IXNhd7jY6FfzxxUjlsg/VJeD3k=";
-  };
-
-  installPhase = ''
-    install -D -t $out/lib temporal_tables${postgresql.dlSuffix}
-    install -D -t $out/share/postgresql/extension *.sql
-    install -D -t $out/share/postgresql/extension *.control
- '';
-
-  meta = with lib; {
-    description = "Temporal Tables PostgreSQL Extension";
-    homepage    = "https://github.com/arkhipov/temporal_tables";
-    maintainers = with maintainers; [ ggpeti ];
-    platforms   = postgresql.meta.platforms;
-    license     = licenses.bsd2;
-  };
-}
diff --git a/pkgs/servers/sql/postgresql/ext/timescaledb.nix b/pkgs/servers/sql/postgresql/ext/timescaledb.nix
deleted file mode 100644
index 8e1147630a84..000000000000
--- a/pkgs/servers/sql/postgresql/ext/timescaledb.nix
+++ /dev/null
@@ -1,44 +0,0 @@
-{ lib, stdenv, fetchFromGitHub, cmake, postgresql, openssl, libkrb5, enableUnfree ? true }:
-
-stdenv.mkDerivation rec {
-  pname = "timescaledb${lib.optionalString (!enableUnfree) "-apache"}";
-  version = "2.14.2";
-
-  nativeBuildInputs = [ cmake ];
-  buildInputs = [ postgresql openssl libkrb5 ];
-
-  src = fetchFromGitHub {
-    owner = "timescale";
-    repo = "timescaledb";
-    rev = version;
-    hash = "sha256-gJViEWHtIczvIiQKuvvuwCfWJMxAYoBhCHhD75no6r0=";
-  };
-
-  cmakeFlags = [ "-DSEND_TELEMETRY_DEFAULT=OFF" "-DREGRESS_CHECKS=OFF" "-DTAP_CHECKS=OFF" ]
-    ++ lib.optionals (!enableUnfree) [ "-DAPACHE_ONLY=ON" ]
-    ++ lib.optionals stdenv.isDarwin [ "-DLINTER=OFF" ];
-
-  # Fix the install phase which tries to install into the pgsql extension dir,
-  # and cannot be manually overridden. This is rather fragile but works OK.
-  postPatch = ''
-    for x in CMakeLists.txt sql/CMakeLists.txt; do
-      substituteInPlace "$x" \
-        --replace 'DESTINATION "''${PG_SHAREDIR}/extension"' "DESTINATION \"$out/share/postgresql/extension\""
-    done
-
-    for x in src/CMakeLists.txt src/loader/CMakeLists.txt tsl/src/CMakeLists.txt; do
-      substituteInPlace "$x" \
-        --replace 'DESTINATION ''${PG_PKGLIBDIR}' "DESTINATION \"$out/lib\""
-    done
-  '';
-
-  meta = with lib; {
-    description = "Scales PostgreSQL for time-series data via automatic partitioning across time and space";
-    homepage = "https://www.timescale.com/";
-    changelog = "https://github.com/timescale/timescaledb/blob/${version}/CHANGELOG.md";
-    maintainers = with maintainers; [ marsam ];
-    platforms = postgresql.meta.platforms;
-    license = with licenses; if enableUnfree then tsl else asl20;
-    broken = versionOlder postgresql.version "13";
-  };
-}
diff --git a/pkgs/servers/sql/postgresql/ext/timescaledb_toolkit.nix b/pkgs/servers/sql/postgresql/ext/timescaledb_toolkit.nix
deleted file mode 100644
index 77dd41db7f6d..000000000000
--- a/pkgs/servers/sql/postgresql/ext/timescaledb_toolkit.nix
+++ /dev/null
@@ -1,67 +0,0 @@
-{ lib
-, fetchFromGitHub
-, buildPgrxExtension
-, postgresql
-, nixosTests
-, cargo-pgrx
-, fetchCrate
-, nix-update-script
-, stdenv
-}:
-
-let
-  cargo-pgrx_0_10_2 = cargo-pgrx.overrideAttrs (old: rec {
-    name = "cargo-pgrx-${version}";
-    version = "0.10.2";
-
-    src = fetchCrate {
-      pname = "cargo-pgrx";
-      inherit version;
-      hash = "sha256-FqjfbJmSy5UCpPPPk4bkEyvQCnaH9zYtkI7txgIn+ls=";
-    };
-
-    cargoDeps = old.cargoDeps.overrideAttrs (_: {
-      inherit src;
-      outputHash = "sha256-XyI3RaPI3Edm/tCP2xoZemib2d2n2cAhobgk9Oafg6s=";
-    });
-  });
-
-in
-
-(buildPgrxExtension.override { cargo-pgrx = cargo-pgrx_0_10_2; }) rec {
-  inherit postgresql;
-
-  pname = "timescaledb_toolkit";
-  version = "1.18.0";
-
-  src = fetchFromGitHub {
-    owner = "timescale";
-    repo = "timescaledb-toolkit";
-    rev = version;
-    hash = "sha256-Lm/LFBkG91GeWlJL9RBqP8W0tlhBEeGQ6kXUzzv4xRE=";
-  };
-
-  cargoHash = "sha256-LME8oftHmmiN8GU3eTBTSB6m0CE+KtDFRssL1g2Cjm8=";
-  buildAndTestSubdir = "extension";
-
-  passthru = {
-    updateScript = nix-update-script { };
-    tests = {
-      timescaledb_toolkit = nixosTests.timescaledb;
-    };
-  };
-
-  # tests take really long
-  doCheck = false;
-
-  meta = with lib; {
-    description = "Provide additional tools to ease all things analytic when using TimescaleDB";
-    homepage = "https://github.com/timescale/timescaledb-toolkit";
-    maintainers = with maintainers; [ typetetris ];
-    platforms = postgresql.meta.platforms;
-    license = licenses.asl20;
-
-    # as it needs to be used with timescaledb, simply use the condition from there
-    broken = stdenv.isDarwin;
-  };
-}
diff --git a/pkgs/servers/sql/postgresql/ext/tsearch_extras.nix b/pkgs/servers/sql/postgresql/ext/tsearch_extras.nix
deleted file mode 100644
index b42095acd715..000000000000
--- a/pkgs/servers/sql/postgresql/ext/tsearch_extras.nix
+++ /dev/null
@@ -1,28 +0,0 @@
-{ lib, stdenv, fetchFromGitHub, postgresql }:
-
-stdenv.mkDerivation {
-  pname = "tsearch-extras";
-  version = "0.4";
-
-  src = fetchFromGitHub {
-    owner  = "zulip";
-    repo   = "tsearch_extras";
-    rev    = "84e78f00931c4ef261d98197d6b5d94fc141f742"; # no release tag?
-    sha256 = "18j0saqblg3jhrz38splk173xjwdf32c67ymm18m8n5y94h8d2ba";
-  };
-
-  buildInputs = [ postgresql ];
-
-  installPhase = ''
-    install -D tsearch_extras${postgresql.dlSuffix} -t $out/lib/
-    install -D ./{tsearch_extras--1.0.sql,tsearch_extras.control} -t $out/share/postgresql/extension
-  '';
-
-  meta = with lib; {
-    description = "Provides a few PostgreSQL functions for a lower-level data full text search";
-    homepage = "https://github.com/zulip/tsearch_extras/";
-    license = licenses.postgresql;
-    platforms = postgresql.meta.platforms;
-    maintainers = with maintainers; [ DerTim1 ];
-  };
-}
diff --git a/pkgs/servers/sql/postgresql/ext/tsja.nix b/pkgs/servers/sql/postgresql/ext/tsja.nix
deleted file mode 100644
index f62eae5b6a3e..000000000000
--- a/pkgs/servers/sql/postgresql/ext/tsja.nix
+++ /dev/null
@@ -1,45 +0,0 @@
-{ lib
-, fetchzip
-, nixosTests
-, stdenv
-
-, mecab
-, postgresql
-}:
-
-stdenv.mkDerivation rec {
-  pname = "tsja";
-  version = "0.5.0";
-
-  src = fetchzip {
-    url = "https://www.amris.jp/tsja/tsja-${version}.tar.xz";
-    hash = "sha256-h59UhUG/7biN8NaDiGK6kXDqfhR9uMzt8CpwbJ+PpEM=";
-  };
-
-  postPatch = ''
-    substituteInPlace Makefile \
-      --replace /usr/local/pgsql ${postgresql} \
-      --replace -L/usr/local/lib "" \
-      --replace -I/usr/local/include ""
-    substituteInPlace tsja.c --replace /usr/local/lib/mecab ${mecab}/lib/mecab
-  '';
-
-  buildInputs = [ mecab postgresql ];
-
-  installPhase = ''
-    mkdir -p $out/lib $out/share/postgresql/extension
-    mv libtsja.so $out/lib
-    mv dbinit_libtsja.txt $out/share/postgresql/extension/libtsja_dbinit.sql
-  '';
-
-  passthru.tests.tsja = nixosTests.tsja;
-
-  meta = with lib; {
-    description = "PostgreSQL extension implementing Japanese text search";
-    homepage = "https://www.amris.jp/tsja/index.html";
-    maintainers = with maintainers; [ chayleaf ];
-    # GNU-specific linker options are used
-    platforms = platforms.gnu;
-    license = licenses.gpl2Only;
-  };
-}
diff --git a/pkgs/servers/sql/postgresql/ext/wal2json.nix b/pkgs/servers/sql/postgresql/ext/wal2json.nix
deleted file mode 100644
index 26d4cb0c1541..000000000000
--- a/pkgs/servers/sql/postgresql/ext/wal2json.nix
+++ /dev/null
@@ -1,31 +0,0 @@
-{ lib, stdenv, fetchFromGitHub, postgresql }:
-
-stdenv.mkDerivation rec {
-  pname = "wal2json";
-  version = "2.5";
-
-  src = fetchFromGitHub {
-    owner = "eulerto";
-    repo = "wal2json";
-    rev = "wal2json_${builtins.replaceStrings ["."] ["_"] version}";
-    sha256 = "sha256-Gpc9uDKrs/dmVSFgdgHM453+TaEnhRh9t0gDbSn8FUI=";
-  };
-
-  buildInputs = [ postgresql ];
-
-  makeFlags = [ "USE_PGXS=1" ];
-
-  installPhase = ''
-    install -D -t $out/lib *${postgresql.dlSuffix}
-    install -D -t $out/share/postgresql/extension sql/*.sql
-  '';
-
-  meta = with lib; {
-    description = "PostgreSQL JSON output plugin for changeset extraction";
-    homepage = "https://github.com/eulerto/wal2json";
-    changelog = "https://github.com/eulerto/wal2json/releases/tag/wal2json_${version}";
-    maintainers = with maintainers; [ euank ];
-    platforms = postgresql.meta.platforms;
-    license = licenses.bsd3;
-  };
-}
diff --git a/pkgs/servers/sql/postgresql/packages.nix b/pkgs/servers/sql/postgresql/packages.nix
deleted file mode 100644
index eabcb0613c0d..000000000000
--- a/pkgs/servers/sql/postgresql/packages.nix
+++ /dev/null
@@ -1,107 +0,0 @@
-self: super: {
-
-    age = super.callPackage ./ext/age.nix { };
-
-    anonymizer = super.callPackage ./ext/anonymizer.nix { };
-
-    apache_datasketches = super.callPackage ./ext/apache_datasketches.nix { };
-
-    citus = super.callPackage ./ext/citus.nix { };
-
-    h3-pg = super.callPackage ./ext/h3-pg.nix { };
-
-    hypopg = super.callPackage ./ext/hypopg.nix { };
-
-    jsonb_deep_sum = super.callPackage ./ext/jsonb_deep_sum.nix { };
-
-    lantern = super.callPackage ./ext/lantern.nix { };
-
-    periods = super.callPackage ./ext/periods.nix { };
-
-    postgis = super.callPackage ./ext/postgis.nix { };
-
-    pg_auto_failover = super.callPackage ./ext/pg_auto_failover.nix { };
-
-    pg_bigm = super.callPackage ./ext/pg_bigm.nix { };
-
-    pg_ed25519 = super.callPackage ./ext/pg_ed25519.nix { };
-
-    pg_embedding = super.callPackage ./ext/pg_embedding.nix { };
-
-    pg_hint_plan = super.callPackage ./ext/pg_hint_plan.nix { };
-
-    pg_ivm = super.callPackage ./ext/pg_ivm.nix { };
-
-    pg_rational = super.callPackage ./ext/pg_rational.nix { };
-
-    pg_repack = super.callPackage ./ext/pg_repack.nix { };
-
-    pg_similarity = super.callPackage ./ext/pg_similarity.nix { };
-
-    pgaudit = super.callPackage ./ext/pgaudit.nix { };
-
-    pgroonga = super.callPackage ./ext/pgroonga.nix { };
-
-    pgsodium = super.callPackage ./ext/pgsodium.nix { };
-
-    pgsql-http = super.callPackage ./ext/pgsql-http.nix { };
-
-    pgvecto-rs = super.callPackage ./ext/pgvecto-rs { };
-
-    pgvector = super.callPackage ./ext/pgvector.nix { };
-
-    plpgsql_check = super.callPackage ./ext/plpgsql_check.nix { };
-
-    plr = super.callPackage ./ext/plr.nix { };
-
-    plv8 = super.callPackage ./ext/plv8 { };
-
-    pgjwt = super.callPackage ./ext/pgjwt.nix { };
-
-    cstore_fdw = super.callPackage ./ext/cstore_fdw.nix { };
-
-    pg_hll = super.callPackage ./ext/pg_hll.nix { };
-
-    pg_cron = super.callPackage ./ext/pg_cron.nix { };
-
-    pg_topn = super.callPackage ./ext/pg_topn.nix { };
-
-    pg_net = super.callPackage ./ext/pg_net.nix { };
-
-    pgtap = super.callPackage ./ext/pgtap.nix { };
-
-    smlar = super.callPackage ./ext/smlar.nix { };
-
-    temporal_tables = super.callPackage ./ext/temporal_tables.nix { };
-
-    timescaledb = super.callPackage ./ext/timescaledb.nix { };
-    timescaledb-apache = super.callPackage ./ext/timescaledb.nix { enableUnfree = false; };
-
-    timescaledb_toolkit = super.callPackage ./ext/timescaledb_toolkit.nix { };
-
-    tsearch_extras = super.callPackage ./ext/tsearch_extras.nix { };
-
-    tds_fdw = super.callPackage ./ext/tds_fdw.nix { };
-
-    pgrouting = super.callPackage ./ext/pgrouting.nix { };
-
-    pg_partman = super.callPackage ./ext/pg_partman.nix { };
-
-    pg_relusage = super.callPackage ./ext/pg_relusage.nix { };
-
-    pg_safeupdate = super.callPackage ./ext/pg_safeupdate.nix { };
-
-    pg_squeeze = super.callPackage ./ext/pg_squeeze.nix { };
-
-    pg_uuidv7 = super.callPackage ./ext/pg_uuidv7.nix { };
-
-    promscale_extension = super.callPackage ./ext/promscale_extension.nix { };
-
-    repmgr = super.callPackage ./ext/repmgr.nix { };
-
-    rum = super.callPackage ./ext/rum.nix { };
-
-    tsja = super.callPackage ./ext/tsja.nix { };
-
-    wal2json = super.callPackage ./ext/wal2json.nix { };
-}
