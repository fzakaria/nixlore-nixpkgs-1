From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 69/72] postgresqlPackages: load automatically from ext/ folder
Date: Sun, 16 Mar 2025 20:39:04 +0000
Message-ID: <390487.patch.6e0738b8c275@nixpkgs.nixlore.dev>
In-Reply-To: <390487@nixpkgs.nixlore.dev>
References: <390487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390487/commits/6e0738b8c275988969f1fbb4b7ad343d940563bf
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No need to manually put them in the default.nix file anymore.
---
 pkgs/servers/sql/postgresql/ext.nix           |  14 ++
 pkgs/servers/sql/postgresql/ext/default.nix   | 127 ---------------
 .../sql/postgresql/ext/pgvecto-rs/default.nix | 109 -------------
 .../sql/postgresql/ext/pgvecto-rs/package.nix | 109 +++++++++++++
 .../sql/postgresql/ext/plv8/default.nix       | 145 ------------------
 .../sql/postgresql/ext/plv8/package.nix       | 145 ++++++++++++++++++
 pkgs/servers/sql/postgresql/generic.nix       |   2 +-
 7 files changed, 269 insertions(+), 382 deletions(-)
 create mode 100644 pkgs/servers/sql/postgresql/ext.nix
 delete mode 100644 pkgs/servers/sql/postgresql/ext/default.nix
 delete mode 100644 pkgs/servers/sql/postgresql/ext/pgvecto-rs/default.nix
 create mode 100644 pkgs/servers/sql/postgresql/ext/pgvecto-rs/package.nix
 delete mode 100644 pkgs/servers/sql/postgresql/ext/plv8/default.nix
 create mode 100644 pkgs/servers/sql/postgresql/ext/plv8/package.nix

diff --git a/pkgs/servers/sql/postgresql/ext.nix b/pkgs/servers/sql/postgresql/ext.nix
new file mode 100644
index 000000000000..5095275a423d
--- /dev/null
+++ b/pkgs/servers/sql/postgresql/ext.nix
@@ -0,0 +1,14 @@
+self: super:
+let
+  inherit (self) lib config;
+in
+(lib.packagesFromDirectoryRecursive {
+  inherit (super) callPackage;
+  directory = ./ext;
+})
+// {
+  timescaledb-apache = super.callPackage ./ext/timescaledb.nix { enableUnfree = false; };
+}
+// lib.optionalAttrs config.allowAliases {
+  pg_embedding = throw "PostgreSQL extension `pg_embedding` has been removed since the project has been abandoned. Upstream's recommendation is to use pgvector instead (https://neon.tech/docs/extensions/pg_embedding#migrate-from-pg_embedding-to-pgvector)";
+}
diff --git a/pkgs/servers/sql/postgresql/ext/default.nix b/pkgs/servers/sql/postgresql/ext/default.nix
deleted file mode 100644
index 1c65255d056f..000000000000
--- a/pkgs/servers/sql/postgresql/ext/default.nix
+++ /dev/null
@@ -1,127 +0,0 @@
-self: super: let
-  inherit (self) lib config;
-in {
-
-    age = super.callPackage ./age.nix { };
-
-    anonymizer = super.callPackage ./anonymizer.nix { };
-
-    apache_datasketches = super.callPackage ./apache_datasketches.nix { };
-
-    citus = super.callPackage ./citus.nix { };
-
-    h3-pg = super.callPackage ./h3-pg.nix { };
-
-    hypopg = super.callPackage ./hypopg.nix { };
-
-    jsonb_deep_sum = super.callPackage ./jsonb_deep_sum.nix { };
-
-    lantern = super.callPackage ./lantern.nix { };
-
-    periods = super.callPackage ./periods.nix { };
-
-    postgis = super.callPackage ./postgis.nix { };
-
-    pg_auto_failover = super.callPackage ./pg_auto_failover.nix { };
-
-    pg_byteamagic = super.callPackage ./pg_byteamagic.nix { };
-
-    pg_bigm = super.callPackage ./pg_bigm.nix { };
-
-    pg_ed25519 = super.callPackage ./pg_ed25519.nix { };
-
-    pg_hint_plan = super.callPackage ./pg_hint_plan.nix { };
-
-    pg_ivm = super.callPackage ./pg_ivm.nix { };
-
-    pg_libversion = super.callPackage ./pg_libversion.nix { };
-
-    pg_rational = super.callPackage ./pg_rational.nix { };
-
-    pg_repack = super.callPackage ./pg_repack.nix { };
-
-    pg_similarity = super.callPackage ./pg_similarity.nix { };
-
-    pgaudit = super.callPackage ./pgaudit.nix { };
-
-    pgmq = super.callPackage ./pgmq.nix { };
-
-    pgroonga = super.callPackage ./pgroonga.nix { };
-
-    pgsodium = super.callPackage ./pgsodium.nix { };
-
-    pgsql-http = super.callPackage ./pgsql-http.nix { };
-
-    pgvecto-rs = super.callPackage ./pgvecto-rs { };
-
-    pgvector = super.callPackage ./pgvector.nix { };
-
-    plpgsql_check = super.callPackage ./plpgsql_check.nix { };
-
-    plr = super.callPackage ./plr.nix { };
-
-    plv8 = super.callPackage ./plv8 { };
-
-    pgjwt = super.callPackage ./pgjwt.nix { };
-
-    cstore_fdw = super.callPackage ./cstore_fdw.nix { };
-
-    pg_hll = super.callPackage ./pg_hll.nix { };
-
-    pg_cron = super.callPackage ./pg_cron.nix { };
-
-    pg_tle = super.callPackage ./pg_tle.nix { };
-
-    pg_topn = super.callPackage ./pg_topn.nix { };
-
-    pg_net = super.callPackage ./pg_net.nix { };
-
-    pg-gvm = super.callPackage ./pg-gvm.nix { };
-
-    pg-semver = super.callPackage ./pg-semver.nix { };
-
-    pgtap = super.callPackage ./pgtap.nix { };
-
-    smlar = super.callPackage ./smlar.nix { };
-
-    system_stats = super.callPackage ./system_stats.nix { };
-
-    temporal_tables = super.callPackage ./temporal_tables.nix { };
-
-    timescaledb = super.callPackage ./timescaledb.nix { };
-    timescaledb-apache = super.callPackage ./timescaledb.nix { enableUnfree = false; };
-
-    timescaledb_toolkit = super.callPackage ./timescaledb_toolkit.nix { };
-
-    tds_fdw = super.callPackage ./tds_fdw.nix { };
-
-    pgrouting = super.callPackage ./pgrouting.nix { };
-
-    pgx_ulid = super.callPackage ./pgx_ulid.nix { };
-
-    pg_partman = super.callPackage ./pg_partman.nix { };
-
-    pg_relusage = super.callPackage ./pg_relusage.nix { };
-
-    pg_roaringbitmap = super.callPackage ./pg_roaringbitmap.nix { };
-
-    pg_safeupdate = super.callPackage ./pg_safeupdate.nix { };
-
-    pg_squeeze = super.callPackage ./pg_squeeze.nix { };
-
-    pg_uuidv7 = super.callPackage ./pg_uuidv7.nix { };
-
-    repmgr = super.callPackage ./repmgr.nix { };
-
-    rum = super.callPackage ./rum.nix { };
-
-    sqlite_fdw = super.callPackage ./sqlite_fdw.nix { };
-
-    tsja = super.callPackage ./tsja.nix { };
-
-    wal2json = super.callPackage ./wal2json.nix { };
-
-    pgddl = super.callPackage ./pgddl.nix {};
-} // lib.optionalAttrs config.allowAliases {
-  pg_embedding = throw "PostgreSQL extension `pg_embedding` has been removed since the project has been abandoned. Upstream's recommendation is to use pgvector instead (https://neon.tech/docs/extensions/pg_embedding#migrate-from-pg_embedding-to-pgvector)";
-}
diff --git a/pkgs/servers/sql/postgresql/ext/pgvecto-rs/default.nix b/pkgs/servers/sql/postgresql/ext/pgvecto-rs/default.nix
deleted file mode 100644
index 800a0b1fa279..000000000000
--- a/pkgs/servers/sql/postgresql/ext/pgvecto-rs/default.nix
+++ /dev/null
@@ -1,109 +0,0 @@
-{
-  buildPgrxExtension,
-  cargo-pgrx_0_12_0_alpha_1,
-  clang_16,
-  fetchFromGitHub,
-  lib,
-  nix-update-script,
-  nixosTests,
-  openssl,
-  pkg-config,
-  postgresql,
-  replaceVars,
-  rustPlatform,
-  stdenv,
-}:
-
-let
-  # Upstream only works with clang 16, so we're pinning it here to
-  # avoid future incompatibility.
-  # See https://docs.pgvecto.rs/developers/development.html#environment, step 4
-  clang = clang_16;
-  rustPlatform' = rustPlatform // {
-    bindgenHook = rustPlatform.bindgenHook.override { inherit clang; };
-  };
-
-in
-(buildPgrxExtension.override {
-  # Upstream only works with a fixed version of cargo-pgrx for each release,
-  # so we're pinning it here to avoid future incompatibility.
-  # See https://docs.pgvecto.rs/developers/development.html#environment, step 6
-  cargo-pgrx = cargo-pgrx_0_12_0_alpha_1;
-  rustPlatform = rustPlatform';
-})
-  rec {
-    inherit postgresql;
-
-    pname = "pgvecto-rs";
-    version = "0.3.0";
-
-    buildInputs = [ openssl ];
-    nativeBuildInputs = [ pkg-config ];
-
-    patches = [
-      # Tell the `c` crate to use the flags from the rust bindgen hook
-      (replaceVars ./0001-read-clang-flags-from-environment.diff {
-        clang = lib.getExe clang;
-      })
-    ];
-
-    src = fetchFromGitHub {
-      owner = "tensorchord";
-      repo = "pgvecto.rs";
-      tag = "v${version}";
-      hash = "sha256-X7BY2Exv0xQNhsS/GA7GNvj9OeVDqVCd/k3lUkXtfgE=";
-    };
-
-    # Package has git dependencies on Cargo.lock (instead of just crate.io dependencies),
-    # so cargoHash does not work, therefore we have to include Cargo.lock in nixpkgs.
-    cargoLock = {
-      lockFile = ./Cargo.lock;
-      outputHashes = {
-        "pgrx-0.12.0-alpha.1" = "sha256-HSQrAR9DFJsi4ZF4hLiJ1sIy+M9Ygva2+WxeUzflOLk=";
-      };
-    };
-
-    # Set appropriate version on vectors.control, otherwise it won't show up on PostgreSQL
-    postPatch = ''
-      substituteInPlace ./vectors.control --subst-var-by CARGO_VERSION ${version}
-    '';
-
-    # Include upgrade scripts in the final package
-    # https://github.com/tensorchord/pgvecto.rs/blob/v0.2.0/scripts/ci_package.sh#L6-L8
-    postInstall = ''
-      cp sql/upgrade/* $out/share/postgresql/extension/
-    '';
-
-    env = {
-      # Needed to get openssl-sys to use pkg-config.
-      OPENSSL_NO_VENDOR = 1;
-
-      # Bypass rust nightly features not being available on rust stable
-      RUSTC_BOOTSTRAP = 1;
-    };
-
-    # This crate does not have the "pg_test" feature
-    usePgTestCheckFeature = false;
-
-    passthru = {
-      updateScript = nix-update-script { };
-      tests = nixosTests.postgresql.pgvecto-rs.passthru.override postgresql;
-    };
-
-    meta = {
-      # Upstream removed support for PostgreSQL 13 on 0.3.0: https://github.com/tensorchord/pgvecto.rs/issues/343
-      broken =
-        (lib.versionOlder postgresql.version "14")
-        ||
-          # PostgreSQL 17 support issue upstream: https://github.com/tensorchord/pgvecto.rs/issues/607
-          # Check after next package update.
-          lib.versionAtLeast postgresql.version "17" && version == "0.3.0";
-      description = "Scalable, Low-latency and Hybrid-enabled Vector Search in Postgres";
-      homepage = "https://github.com/tensorchord/pgvecto.rs";
-      license = lib.licenses.asl20;
-      maintainers = with lib.maintainers; [
-        diogotcorreia
-        esclear
-      ];
-    };
-  }
diff --git a/pkgs/servers/sql/postgresql/ext/pgvecto-rs/package.nix b/pkgs/servers/sql/postgresql/ext/pgvecto-rs/package.nix
new file mode 100644
index 000000000000..800a0b1fa279
--- /dev/null
+++ b/pkgs/servers/sql/postgresql/ext/pgvecto-rs/package.nix
@@ -0,0 +1,109 @@
+{
+  buildPgrxExtension,
+  cargo-pgrx_0_12_0_alpha_1,
+  clang_16,
+  fetchFromGitHub,
+  lib,
+  nix-update-script,
+  nixosTests,
+  openssl,
+  pkg-config,
+  postgresql,
+  replaceVars,
+  rustPlatform,
+  stdenv,
+}:
+
+let
+  # Upstream only works with clang 16, so we're pinning it here to
+  # avoid future incompatibility.
+  # See https://docs.pgvecto.rs/developers/development.html#environment, step 4
+  clang = clang_16;
+  rustPlatform' = rustPlatform // {
+    bindgenHook = rustPlatform.bindgenHook.override { inherit clang; };
+  };
+
+in
+(buildPgrxExtension.override {
+  # Upstream only works with a fixed version of cargo-pgrx for each release,
+  # so we're pinning it here to avoid future incompatibility.
+  # See https://docs.pgvecto.rs/developers/development.html#environment, step 6
+  cargo-pgrx = cargo-pgrx_0_12_0_alpha_1;
+  rustPlatform = rustPlatform';
+})
+  rec {
+    inherit postgresql;
+
+    pname = "pgvecto-rs";
+    version = "0.3.0";
+
+    buildInputs = [ openssl ];
+    nativeBuildInputs = [ pkg-config ];
+
+    patches = [
+      # Tell the `c` crate to use the flags from the rust bindgen hook
+      (replaceVars ./0001-read-clang-flags-from-environment.diff {
+        clang = lib.getExe clang;
+      })
+    ];
+
+    src = fetchFromGitHub {
+      owner = "tensorchord";
+      repo = "pgvecto.rs";
+      tag = "v${version}";
+      hash = "sha256-X7BY2Exv0xQNhsS/GA7GNvj9OeVDqVCd/k3lUkXtfgE=";
+    };
+
+    # Package has git dependencies on Cargo.lock (instead of just crate.io dependencies),
+    # so cargoHash does not work, therefore we have to include Cargo.lock in nixpkgs.
+    cargoLock = {
+      lockFile = ./Cargo.lock;
+      outputHashes = {
+        "pgrx-0.12.0-alpha.1" = "sha256-HSQrAR9DFJsi4ZF4hLiJ1sIy+M9Ygva2+WxeUzflOLk=";
+      };
+    };
+
+    # Set appropriate version on vectors.control, otherwise it won't show up on PostgreSQL
+    postPatch = ''
+      substituteInPlace ./vectors.control --subst-var-by CARGO_VERSION ${version}
+    '';
+
+    # Include upgrade scripts in the final package
+    # https://github.com/tensorchord/pgvecto.rs/blob/v0.2.0/scripts/ci_package.sh#L6-L8
+    postInstall = ''
+      cp sql/upgrade/* $out/share/postgresql/extension/
+    '';
+
+    env = {
+      # Needed to get openssl-sys to use pkg-config.
+      OPENSSL_NO_VENDOR = 1;
+
+      # Bypass rust nightly features not being available on rust stable
+      RUSTC_BOOTSTRAP = 1;
+    };
+
+    # This crate does not have the "pg_test" feature
+    usePgTestCheckFeature = false;
+
+    passthru = {
+      updateScript = nix-update-script { };
+      tests = nixosTests.postgresql.pgvecto-rs.passthru.override postgresql;
+    };
+
+    meta = {
+      # Upstream removed support for PostgreSQL 13 on 0.3.0: https://github.com/tensorchord/pgvecto.rs/issues/343
+      broken =
+        (lib.versionOlder postgresql.version "14")
+        ||
+          # PostgreSQL 17 support issue upstream: https://github.com/tensorchord/pgvecto.rs/issues/607
+          # Check after next package update.
+          lib.versionAtLeast postgresql.version "17" && version == "0.3.0";
+      description = "Scalable, Low-latency and Hybrid-enabled Vector Search in Postgres";
+      homepage = "https://github.com/tensorchord/pgvecto.rs";
+      license = lib.licenses.asl20;
+      maintainers = with lib.maintainers; [
+        diogotcorreia
+        esclear
+      ];
+    };
+  }
diff --git a/pkgs/servers/sql/postgresql/ext/plv8/default.nix b/pkgs/servers/sql/postgresql/ext/plv8/default.nix
deleted file mode 100644
index 7ab270d50f04..000000000000
--- a/pkgs/servers/sql/postgresql/ext/plv8/default.nix
+++ /dev/null
@@ -1,145 +0,0 @@
-{
-  buildPostgresqlExtension,
-  fetchFromGitHub,
-  jitSupport,
-  lib,
-  nodejs_20,
-  perl,
-  postgresql,
-  stdenv,
-  # For test
-  coreutils,
-  gnugrep,
-  runCommand,
-}:
-
-let
-  libv8 = nodejs_20.libv8;
-in
-buildPostgresqlExtension (finalAttrs: {
-  pname = "plv8";
-  version = "3.2.3";
-
-  src = fetchFromGitHub {
-    owner = "plv8";
-    repo = "plv8";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-ivQZJSNn5giWF351fqZ7mBZoJkGtby5T7beK45g3Zqs=";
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
-    libv8
-  ];
-
-  buildFlags = [ "all" ];
-
-  makeFlags = [
-    # Nixpkgs build a v8 monolith instead of separate v8_libplatform.
-    "USE_SYSTEM_V8=1"
-    "SHLIB_LINK=-lv8"
-    "V8_OUTDIR=${libv8}/lib"
-  ];
-
-  # No configure script.
-  dontConfigure = true;
-
-  postPatch = ''
-    patchShebangs ./generate_upgrade.sh
-  '';
-
-  passthru = {
-    tests =
-      let
-        postgresqlWithSelf = postgresql.withPackages (_: [
-          finalAttrs.finalPackage
-        ]);
-      in
-      {
-        smoke = runCommand "plv8-smoke-test" { } ''
-          export PATH=${
-            lib.makeBinPath [
-              postgresqlWithSelf
-              coreutils
-              gnugrep
-            ]
-          }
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
-          inherit (finalAttrs)
-            src
-            patches
-            nativeBuildInputs
-            buildInputs
-            dontConfigure
-            ;
-
-          buildPhase = ''
-            runHook preBuild
-
-            # The regression tests need to be run in the order specified in the Makefile.
-            echo -e "include Makefile\nprint_regress_files:\n\t@echo \$(REGRESS)" > Makefile.regress
-            REGRESS_TESTS=$(make -f Makefile.regress print_regress_files)
-
-            ${lib.getDev postgresql}/lib/pgxs/src/test/regress/pg_regress \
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
-  meta = {
-    description = "V8 Engine Javascript Procedural Language add-on for PostgreSQL";
-    homepage = "https://plv8.github.io/";
-    changelog = "https://github.com/plv8/plv8/blob/r${finalAttrs.version}/Changes";
-    maintainers = [ ];
-    platforms = [
-      "x86_64-linux"
-      "aarch64-linux"
-    ];
-    license = lib.licenses.postgresql;
-    broken = jitSupport;
-  };
-})
diff --git a/pkgs/servers/sql/postgresql/ext/plv8/package.nix b/pkgs/servers/sql/postgresql/ext/plv8/package.nix
new file mode 100644
index 000000000000..7ab270d50f04
--- /dev/null
+++ b/pkgs/servers/sql/postgresql/ext/plv8/package.nix
@@ -0,0 +1,145 @@
+{
+  buildPostgresqlExtension,
+  fetchFromGitHub,
+  jitSupport,
+  lib,
+  nodejs_20,
+  perl,
+  postgresql,
+  stdenv,
+  # For test
+  coreutils,
+  gnugrep,
+  runCommand,
+}:
+
+let
+  libv8 = nodejs_20.libv8;
+in
+buildPostgresqlExtension (finalAttrs: {
+  pname = "plv8";
+  version = "3.2.3";
+
+  src = fetchFromGitHub {
+    owner = "plv8";
+    repo = "plv8";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-ivQZJSNn5giWF351fqZ7mBZoJkGtby5T7beK45g3Zqs=";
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
+    libv8
+  ];
+
+  buildFlags = [ "all" ];
+
+  makeFlags = [
+    # Nixpkgs build a v8 monolith instead of separate v8_libplatform.
+    "USE_SYSTEM_V8=1"
+    "SHLIB_LINK=-lv8"
+    "V8_OUTDIR=${libv8}/lib"
+  ];
+
+  # No configure script.
+  dontConfigure = true;
+
+  postPatch = ''
+    patchShebangs ./generate_upgrade.sh
+  '';
+
+  passthru = {
+    tests =
+      let
+        postgresqlWithSelf = postgresql.withPackages (_: [
+          finalAttrs.finalPackage
+        ]);
+      in
+      {
+        smoke = runCommand "plv8-smoke-test" { } ''
+          export PATH=${
+            lib.makeBinPath [
+              postgresqlWithSelf
+              coreutils
+              gnugrep
+            ]
+          }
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
+          inherit (finalAttrs)
+            src
+            patches
+            nativeBuildInputs
+            buildInputs
+            dontConfigure
+            ;
+
+          buildPhase = ''
+            runHook preBuild
+
+            # The regression tests need to be run in the order specified in the Makefile.
+            echo -e "include Makefile\nprint_regress_files:\n\t@echo \$(REGRESS)" > Makefile.regress
+            REGRESS_TESTS=$(make -f Makefile.regress print_regress_files)
+
+            ${lib.getDev postgresql}/lib/pgxs/src/test/regress/pg_regress \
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
+  meta = {
+    description = "V8 Engine Javascript Procedural Language add-on for PostgreSQL";
+    homepage = "https://plv8.github.io/";
+    changelog = "https://github.com/plv8/plv8/blob/r${finalAttrs.version}/Changes";
+    maintainers = [ ];
+    platforms = [
+      "x86_64-linux"
+      "aarch64-linux"
+    ];
+    license = lib.licenses.postgresql;
+    broken = jitSupport;
+  };
+})
diff --git a/pkgs/servers/sql/postgresql/generic.nix b/pkgs/servers/sql/postgresql/generic.nix
index ca157411536e..ee3e2936b8fe 100644
--- a/pkgs/servers/sql/postgresql/generic.nix
+++ b/pkgs/servers/sql/postgresql/generic.nix
@@ -459,7 +459,7 @@ let
                 callPackage = newScope (scope // this.pkgs);
               };
             in
-            import ./ext newSelf newSuper;
+            import ./ext.nix newSelf newSuper;
 
           withPackages = postgresqlWithPackages {
             inherit buildEnv;
