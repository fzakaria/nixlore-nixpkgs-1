From: "Audrey Dutcher" <audrey@rhelmot.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cargo-pgrx: fix cross compilation
Date: Fri, 07 Mar 2025 06:02:49 +0000
Message-ID: <387806.patch.d26afc7e9f4b@nixpkgs.nixlore.dev>
In-Reply-To: <387806@nixpkgs.nixlore.dev>
References: <387806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387806/commits/d26afc7e9f4b5ab5ea0613e9f78c965531b79486
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../rust/cargo-pgrx/buildPgrxExtension.nix    | 51 +++++++++++--------
 .../tools/rust/cargo-pgrx/default.nix         | 18 +++++++
 2 files changed, 49 insertions(+), 20 deletions(-)

diff --git a/pkgs/development/tools/rust/cargo-pgrx/buildPgrxExtension.nix b/pkgs/development/tools/rust/cargo-pgrx/buildPgrxExtension.nix
index 504ad1a0bbdf..fcb7f2bbccae 100644
--- a/pkgs/development/tools/rust/cargo-pgrx/buildPgrxExtension.nix
+++ b/pkgs/development/tools/rust/cargo-pgrx/buildPgrxExtension.nix
@@ -83,6 +83,9 @@ let
     exit 0
   '';
   maybeDebugFlag = lib.optionalString (buildType != "release") "--debug";
+  maybeTargetFlag = lib.optionalString (
+    stdenv.buildPlatform != stdenv.hostPlatform
+  ) "--target ${stdenv.hostPlatform.config}";
   maybeEnterBuildAndTestSubdir = lib.optionalString (buildAndTestSubdir != null) ''
     export CARGO_TARGET_DIR="$(pwd)/target"
     pushd "${buildAndTestSubdir}"
@@ -90,24 +93,30 @@ let
   maybeLeaveBuildAndTestSubdir = lib.optionalString (buildAndTestSubdir != null) "popd";
 
   pgrxPostgresMajor = lib.versions.major postgresql.version;
-  preBuildAndTest = ''
-    export PGRX_HOME="$(mktemp -d)"
-    export PGDATA="$PGRX_HOME/data-${pgrxPostgresMajor}/"
-    cargo-pgrx pgrx init "--pg${pgrxPostgresMajor}" ${lib.getDev postgresql}/bin/pg_config
-
-    # unix sockets work in sandbox, too.
-    export PGHOST="$(mktemp -d)"
-    cat > "$PGDATA/postgresql.conf" <<EOF
-    listen_addresses = ''\''
-    unix_socket_directories = '$PGHOST'
-    EOF
-
-    # This is primarily for Mac or other Nix systems that don't use the nixbld user.
-    export USER="$(whoami)"
-    pg_ctl start
-    createuser --superuser --createdb "$USER" || true
-    pg_ctl stop
-  '';
+  preBuildAndTest =
+    ''
+      export PGRX_HOME="$(mktemp -d)"
+
+      export PGDATA="$PGRX_HOME/data-${pgrxPostgresMajor}/"
+      cargo-pgrx pgrx init "--pg${pgrxPostgresMajor}" ${lib.getDev postgresql}/bin/pg_config${
+        lib.optionalString (stdenv.hostPlatform != stdenv.buildPlatform) "_native --no-run"
+      }
+    ''
+    + lib.optionalString (stdenv.hostPlatform == stdenv.buildPlatform) ''
+
+      # unix sockets work in sandbox, too.
+      export PGHOST="$(mktemp -d)"
+      cat > "$PGDATA/postgresql.conf" <<EOF
+      listen_addresses = ''\''
+      unix_socket_directories = '$PGHOST'
+      EOF
+
+      # This is primarily for Mac or other Nix systems that don't use the nixbld user.
+      export USER="$(whoami)"
+      pg_ctl start
+      createuser --superuser --createdb "$USER" || true
+      pg_ctl stop
+    '';
 
   argsForBuildRustPackage = builtins.removeAttrs args [
     "postgresql"
@@ -140,8 +149,10 @@ let
       PGRX_BUILD_FLAGS="--frozen -j $NIX_BUILD_CORES ${builtins.concatStringsSep " " cargoBuildFlags}" \
       ${lib.optionalString stdenv.hostPlatform.isDarwin ''RUSTFLAGS="''${RUSTFLAGS:+''${RUSTFLAGS} }-Clink-args=-Wl,-undefined,dynamic_lookup"''} \
       cargo pgrx package \
-        --pg-config ${lib.getDev postgresql}/bin/pg_config \
-        ${maybeDebugFlag} \
+        --pg-config ${lib.getDev postgresql}/bin/pg_config${
+          lib.optionalString (stdenv.hostPlatform != stdenv.buildPlatform) "_native"
+        } \
+        ${maybeDebugFlag} ${maybeTargetFlag} \
         --features "${builtins.concatStringsSep " " buildFeatures}" \
         --out-dir "$out"
 
diff --git a/pkgs/development/tools/rust/cargo-pgrx/default.nix b/pkgs/development/tools/rust/cargo-pgrx/default.nix
index fdcdfee56a9a..87a0b24d0e7d 100644
--- a/pkgs/development/tools/rust/cargo-pgrx/default.nix
+++ b/pkgs/development/tools/rust/cargo-pgrx/default.nix
@@ -2,6 +2,7 @@
   lib,
   darwin,
   fetchCrate,
+  fetchpatch,
   openssl,
   pkg-config,
   rustPlatform,
@@ -14,6 +15,7 @@ let
       version,
       hash,
       cargoHash,
+      patches ? [ ],
     }:
     rustPlatform.buildRustPackage rec {
       pname = "cargo-pgrx";
@@ -35,6 +37,9 @@ let
         openssl
       ];
 
+      inherit patches;
+      patchFlags = "-p2";
+
       preCheck = ''
         export PGRX_HOME=$(mktemp -d)
       '';
@@ -62,6 +67,19 @@ in
     version = "0.12.0-alpha.1";
     hash = "sha256-0m9oaqjU42RYyttkTihADDrRMjr2WoK/8sInZALeHws=";
     cargoHash = "sha256-zYjqE7LZLnTaVxWAPWC1ncEjCMlrhy4THtgecB7wBYY=";
+    patches = [
+      # https://github.com/pgcentralfoundation/pgrx/pull/1994
+      (fetchpatch {
+        name = "no-run.patch";
+        url = "https://github.com/rhelmot/pgrx/commit/1b23603d7344a28fca0a19875292ddab21d7a9ac.patch";
+        hash = "sha256-M2mu3wtBIo6WupodWNi11tDFyZl0GGoVvp/zm0bMRyU=";
+      })
+      (fetchpatch {
+        name = "cross-target.patch";
+        url = "https://github.com/rhelmot/pgrx/commit/aa08d873a0100f88d6c41a383718ccbed85153de.patch";
+        hash = "sha256-g5CP7ZQ25vx77QivSSYLk5SeyD/wJ45uJ0xzYqgjdBo=";
+      })
+    ];
   };
 
   cargo-pgrx_0_12_5 = generic {
