From: "Audrey Dutcher" <audrey@rhelmot.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] postgresql.pkgs.pgvecto-rs: fix cross build
Date: Fri, 07 Mar 2025 06:05:29 +0000
Message-ID: <387807.patch.7d4f89aae0a8@nixpkgs.nixlore.dev>
In-Reply-To: <387807@nixpkgs.nixlore.dev>
References: <387807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387807/commits/7d4f89aae0a86c90fd87bfbeeb0a3cc20e5a2bae
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../sql/postgresql/ext/pgvecto-rs/Cargo.lock  |  3 +-
 .../sql/postgresql/ext/pgvecto-rs/default.nix | 58 +++++++++++++++----
 2 files changed, 48 insertions(+), 13 deletions(-)

diff --git a/pkgs/servers/sql/postgresql/ext/pgvecto-rs/Cargo.lock b/pkgs/servers/sql/postgresql/ext/pgvecto-rs/Cargo.lock
index 52dd4913b5a2..8ce41fc55c23 100644
--- a/pkgs/servers/sql/postgresql/ext/pgvecto-rs/Cargo.lock
+++ b/pkgs/servers/sql/postgresql/ext/pgvecto-rs/Cargo.lock
@@ -577,8 +577,7 @@ checksum = "41c270e7540d725e65ac7f1b212ac8ce349719624d7bcff99f8e2e488e8cf03f"
 [[package]]
 name = "cee-scape"
 version = "0.2.0"
-source = "registry+https://github.com/rust-lang/crates.io-index"
-checksum = "4d67dfb052149f779f77e9ce089cea126e00657e8f0d11dafc7901fde4291101"
+source = "git+https://github.com/rhelmot/cee-scape.git?rev=a7a46f10c957560fcf56f2f574da4f2713bae40e#a7a46f10c957560fcf56f2f574da4f2713bae40e"
 dependencies = [
  "cc",
  "libc",
diff --git a/pkgs/servers/sql/postgresql/ext/pgvecto-rs/default.nix b/pkgs/servers/sql/postgresql/ext/pgvecto-rs/default.nix
index b7a1496a37fe..c1cff2fc52a4 100644
--- a/pkgs/servers/sql/postgresql/ext/pgvecto-rs/default.nix
+++ b/pkgs/servers/sql/postgresql/ext/pgvecto-rs/default.nix
@@ -2,8 +2,9 @@
   lib,
   buildPgrxExtension,
   cargo-pgrx_0_12_0_alpha_1,
-  clang_16,
+  buildPackages,
   fetchFromGitHub,
+  fetchpatch,
   nix-update-script,
   nixosTests,
   openssl,
@@ -18,7 +19,7 @@ let
   # Upstream only works with clang 16, so we're pinning it here to
   # avoid future incompatibility.
   # See https://docs.pgvecto.rs/developers/development.html#environment, step 4
-  clang = clang_16;
+  clang = buildPackages.clang_16;
   rustPlatform' = rustPlatform // {
     bindgenHook = rustPlatform.bindgenHook.override { inherit clang; };
   };
@@ -60,27 +61,62 @@ in
       lockFile = ./Cargo.lock;
       outputHashes = {
         "pgrx-0.12.0-alpha.1" = "sha256-HSQrAR9DFJsi4ZF4hLiJ1sIy+M9Ygva2+WxeUzflOLk=";
+        # https://github.com/pnkfelix/cee-scape/pull/27
+        "cee-scape-0.2.0" = "sha256-hFGWthVN9vRE/QyscQb0N/T4W+EJxnMNCMIlYI0TMwA=";
       };
     };
 
-    # Set appropriate version on vectors.control, otherwise it won't show up on PostgreSQL
-    postPatch = ''
-      substituteInPlace ./vectors.control --subst-var-by CARGO_VERSION ${version}
+    postUnpack = ''
+      rm source/Cargo.lock
+      cp ${./Cargo.lock} source/Cargo.lock
+      chmod +w source/Cargo.lock
     '';
 
+    postPatch =
+      # Set appropriate version on vectors.control, otherwise it won't show up on PostgreSQL
+      ''
+        substituteInPlace ./vectors.control --subst-var-by CARGO_VERSION ${version}
+      ''
+      # https://github.com/jemalloc/jemalloc/pull/2812
+      + (
+        let
+          patch = fetchpatch {
+            name = "jemalloc-dep-shared-pthread.patch";
+            url = "https://github.com/jemalloc/jemalloc/commit/86988bb5a8024854a91e27361b35af410019cdc4.patch";
+            hash = "sha256-7ffCaniNx7mIridHbWcX2NOTCEb6S09pYr/lPGm1gV4=";
+          };
+        in
+        ''
+          for jemalloc in $(find .. -name jemalloc); do
+            pushd $jemalloc
+            if [[ -e src/background_thread.c ]]; then
+              patch -p1 <${patch}
+            fi
+            popd
+          done
+        ''
+      );
+
     # Include upgrade scripts in the final package
     # https://github.com/tensorchord/pgvecto.rs/blob/v0.2.0/scripts/ci_package.sh#L6-L8
     postInstall = ''
       cp sql/upgrade/* $out/share/postgresql/extension/
     '';
 
-    env = {
-      # Needed to get openssl-sys to use pkg-config.
-      OPENSSL_NO_VENDOR = 1;
+    env =
+      {
+        # Needed to get openssl-sys to use pkg-config.
+        OPENSSL_NO_VENDOR = 1;
 
-      # Bypass rust nightly features not being available on rust stable
-      RUSTC_BOOTSTRAP = 1;
-    };
+        # Bypass rust nightly features not being available on rust stable
+        RUSTC_BOOTSTRAP = 1;
+
+        "CC_${stdenv.buildPlatform.config}" =
+          "${buildPackages.stdenv.cc}/bin/${buildPackages.stdenv.cc.targetPrefix}cc";
+      }
+      // lib.optionalAttrs (stdenv.buildPlatform.config != stdenv.hostPlatform.config) {
+        "CC_${stdenv.hostPlatform.config}" = "${stdenv.cc}/bin/${stdenv.cc.targetPrefix}cc";
+      };
 
     # This crate does not have the "pg_test" feature
     usePgTestCheckFeature = false;
