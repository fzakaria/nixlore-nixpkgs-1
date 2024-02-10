From: "Mario Rodas" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] postgresqlPackages.pgvecto-rs: fix extension version
Date: Sat, 10 Feb 2024 01:55:03 +0000
Message-ID: <287632.patch.d10d53042a0c@nixpkgs.nixlore.dev>
In-Reply-To: <287632@nixpkgs.nixlore.dev>
References: <287632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287632/commits/d10d53042a0cfc23fdde187823120853e23d2df0
X-GitHub-Login: esclear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Diogo Correia <me@diogotc.com>
---
 .../0001-pgvecto.rs-zeroed-uninit.patch       | 10 -----
 .../sql/postgresql/ext/pgvecto-rs/default.nix | 37 +++++++++++++------
 .../read-clang-flags-from-environment.patch   | 17 +++++++++
 3 files changed, 42 insertions(+), 22 deletions(-)
 delete mode 100644 pkgs/servers/sql/postgresql/ext/pgvecto-rs/0001-pgvecto.rs-zeroed-uninit.patch
 create mode 100644 pkgs/servers/sql/postgresql/ext/pgvecto-rs/read-clang-flags-from-environment.patch

diff --git a/pkgs/servers/sql/postgresql/ext/pgvecto-rs/0001-pgvecto.rs-zeroed-uninit.patch b/pkgs/servers/sql/postgresql/ext/pgvecto-rs/0001-pgvecto.rs-zeroed-uninit.patch
deleted file mode 100644
index 54baeaa9536b..000000000000
--- a/pkgs/servers/sql/postgresql/ext/pgvecto-rs/0001-pgvecto.rs-zeroed-uninit.patch
+++ /dev/null
@@ -1,10 +0,0 @@
---- a/src/lib.rs
-+++ b/src/lib.rs
-@@ -3,6 +3,7 @@
- //! Provides an easy-to-use extension for vector similarity search.
- #![feature(never_type)]
- #![feature(alloc_error_hook)]
-+#![feature(const_maybe_uninit_zeroed)]
- 
- mod bgworker;
- mod datatype;
\ No newline at end of file
diff --git a/pkgs/servers/sql/postgresql/ext/pgvecto-rs/default.nix b/pkgs/servers/sql/postgresql/ext/pgvecto-rs/default.nix
index 5490f16e8d2c..fb8983894bc1 100644
--- a/pkgs/servers/sql/postgresql/ext/pgvecto-rs/default.nix
+++ b/pkgs/servers/sql/postgresql/ext/pgvecto-rs/default.nix
@@ -6,6 +6,7 @@
 , buildPgrxExtension
 , postgresql
 , rustPlatform
+, substituteAll
 , clang_16
 , openssl
 }:
@@ -23,6 +24,18 @@ buildPgrxExtension rec {
     hash = "sha256-kwaGHerEVh6Oxb9jQupSapm7CsKl5CoH6jCv+zbi4FE=";
   };
 
+  patches = [
+    (substituteAll {
+      src = ./read-clang-flags-from-environment.patch;
+      clang = lib.getExe clang_16;
+    })
+  ];
+
+  # Set appropriate version on vectors.control, otherwise it won't show up on PostgreSQL
+  postPatch = ''
+    substituteInPlace vectors.control --subst-var-by CARGO_VERSION ${version}
+  '';
+
   cargoLock = {
     lockFile = ./Cargo.lock;
     outputHashes = {
@@ -31,12 +44,19 @@ buildPgrxExtension rec {
     };
   };
 
-  # Bypass rust nightly features not being available on rust stable
-  RUSTC_BOOTSTRAP = 1;
-  patches = [ ./0001-pgvecto.rs-zeroed-uninit.patch ];
+  env = {
+    # Needed to get openssl-sys to use pkg-config.
+    OPENSSL_NO_VENDOR = 1;
 
-  # Needed to get openssl-sys to use pkg-config.
-  env.OPENSSL_NO_VENDOR = 1;
+    # Bypass rust nightly features not being available on rust stable
+    RUSTC_BOOTSTRAP = 1;
+  };
+
+  # Include upgrade scripts in the final package
+  # https://github.com/tensorchord/pgvecto.rs/blob/v0.2.1/scripts/build_2.sh#L19
+  postInstall = ''
+    cp sql/upgrade/* $out/share/postgresql/extension/
+  '';
 
   passthru = {
     updateScript = nix-update-script { };
@@ -45,15 +65,8 @@ buildPgrxExtension rec {
     };
   };
 
-  # pgvecto.rs requires clang 16 to be built.
-  postPatch = ''
-    substituteInPlace crates/c/build.rs \
-      --replace '"clang-16"' '"${lib.getExe clang_16}"'
-  '';
-
   nativeBuildInputs = [
     rustPlatform.bindgenHook
-    rustPlatform.cargoSetupHook
     pkg-config
   ];
   buildInputs = [
diff --git a/pkgs/servers/sql/postgresql/ext/pgvecto-rs/read-clang-flags-from-environment.patch b/pkgs/servers/sql/postgresql/ext/pgvecto-rs/read-clang-flags-from-environment.patch
new file mode 100644
index 000000000000..dd02acd3e073
--- /dev/null
+++ b/pkgs/servers/sql/postgresql/ext/pgvecto-rs/read-clang-flags-from-environment.patch
@@ -0,0 +1,17 @@
+--- a/crates/c/build.rs
++++ b/crates/c/build.rs
+@@ -1,9 +1,13 @@
+ fn main() {
+     println!("cargo:rerun-if-changed=src/c.h");
+     println!("cargo:rerun-if-changed=src/c.c");
++    println!("cargo:rerun-if-env-changed=BINDGEN_EXTRA_CLANG_ARGS");
+     cc::Build::new()
+-        .compiler("clang-16")
++        .compiler("@clang@")
+         .file("./src/c.c")
++        // read env var set by rustPlatform.bindgenHook
++        .try_flags_from_environment("BINDGEN_EXTRA_CLANG_ARGS")
++        .expect("the BINDGEN_EXTRA_CLANG_ARGS environment variable must be specified and UTF-8")
+         .opt_level(3)
+         .debug(true)
+         .compile("pgvectorsc");
