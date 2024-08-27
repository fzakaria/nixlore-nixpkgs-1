From: =?utf-8?q?Jan_van_Br=C3=BCgge?= <supermanitu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] pgvecto-rs: fix build
Date: Tue, 27 Aug 2024 06:02:48 +0000
Message-ID: <337642.patch.c0ee4c1770aa@nixpkgs.nixlore.dev>
In-Reply-To: <337642@nixpkgs.nixlore.dev>
References: <337642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337642/commits/c0ee4c1770aa1ef998c977c4cc653a07ec95d9bf
X-GitHub-Login: jamesmstone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/rust/cargo-pgrx/default.nix  |  6 ++++--
 .../rust/cargo-pgrx/fix_empty_rustc_args.patch      | 13 +++++++++++++
 2 files changed, 17 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/development/tools/rust/cargo-pgrx/fix_empty_rustc_args.patch

diff --git a/pkgs/development/tools/rust/cargo-pgrx/default.nix b/pkgs/development/tools/rust/cargo-pgrx/default.nix
index 3aa7003b7567..79727420f94b 100644
--- a/pkgs/development/tools/rust/cargo-pgrx/default.nix
+++ b/pkgs/development/tools/rust/cargo-pgrx/default.nix
@@ -60,11 +60,13 @@ in
     cargoHash = "sha256-syZ3cQq8qDHBLvqmNDGoxeK6zXHJ47Jwkw3uhaXNCzI=";
   };
 
-  cargo-pgrx_0_11_2 = generic {
+  cargo-pgrx_0_11_2 = (generic {
     version = "0.11.2";
     hash = "sha256-8NlpMDFaltTIA8G4JioYm8LaPJ2RGKH5o6sd6lBHmmM=";
     cargoHash = "sha256-qTb3JV3u42EilaK2jP9oa5D09mkuHyRbGGRs9Rg4TzI=";
-  };
+  }).overrideAttrs (prev: {
+    patches = prev.patches ++ [ ./fix_empty_rustc_args.patch ];
+  });
 
   cargo-pgrx_0_11_3 = generic {
     version = "0.11.3";
diff --git a/pkgs/development/tools/rust/cargo-pgrx/fix_empty_rustc_args.patch b/pkgs/development/tools/rust/cargo-pgrx/fix_empty_rustc_args.patch
new file mode 100644
index 000000000000..399af3b6fd7b
--- /dev/null
+++ b/pkgs/development/tools/rust/cargo-pgrx/fix_empty_rustc_args.patch
@@ -0,0 +1,13 @@
+diff --git a/src/command/schema.rs b/src/command/schema.rs
+index 96a76bdd..9d1ff146 100644
+--- a/src/command/schema.rs
++++ b/src/command/schema.rs
+@@ -529,7 +529,7 @@ fn create_stub(
+     so_rustc_invocation.stderr(Stdio::inherit());
+ 
+     if let Some(rustc_flags_str) = std::env::var("RUSTFLAGS").ok() {
+-        let rustc_flags = rustc_flags_str.split(' ').collect::<Vec<_>>();
++        let rustc_flags = rustc_flags_str.split(' ').filter(|&x| !x.is_empty()).collect::<Vec<_>>();
+         so_rustc_invocation.args(rustc_flags);
+     }
+ 
