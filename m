From: "amesgen" <amesgen@amesgen.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bao: fix tests
Date: Sat, 02 Nov 2024 14:05:59 +0000
Message-ID: <353130.patch.010ee56428f8@nixpkgs.nixlore.dev>
In-Reply-To: <353130@nixpkgs.nixlore.dev>
References: <353130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353130/commits/010ee56428f826669940a75391c1ccdd3a387e4e
X-GitHub-Login: amesgen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/bao/default.nix    |  7 ++++-
 pkgs/tools/security/bao/test-exe.patch | 40 ++++++++++++++++++++++++++
 2 files changed, 46 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/tools/security/bao/test-exe.patch

diff --git a/pkgs/tools/security/bao/default.nix b/pkgs/tools/security/bao/default.nix
index 5531b7c3323c..c36a1f34e96d 100644
--- a/pkgs/tools/security/bao/default.nix
+++ b/pkgs/tools/security/bao/default.nix
@@ -13,7 +13,12 @@ rustPlatform.buildRustPackage rec {
     hash = "sha256-+MjfqIg/aKPWhzxbPJ0dnS4egCj50Ib7ob3zXUSBXRg=";
   };
 
-  cargoHash = "sha256-SNsRN5XgchZq6/BZnMeahIqnkP4Jq6bZxbE5cDVpsQA=";
+  cargoPatches = [
+    # https://github.com/oconnor663/bao/pull/55
+    ./test-exe.patch
+  ];
+
+  cargoHash = "sha256-mmhTG3WXVjIKtaz2xP9aYI9GQNTbx4l3c6UgKSMgQJU=";
 
   meta = {
     description = "Implementation of BLAKE3 verified streaming";
diff --git a/pkgs/tools/security/bao/test-exe.patch b/pkgs/tools/security/bao/test-exe.patch
new file mode 100644
index 000000000000..0dd08724b53a
--- /dev/null
+++ b/pkgs/tools/security/bao/test-exe.patch
@@ -0,0 +1,40 @@
+diff --git a/Cargo.toml b/Cargo.toml
+index 2f66e42..34240e8 100644
+--- a/Cargo.toml
++++ b/Cargo.toml
+@@ -26,6 +26,9 @@ path = "src/main.rs"
+ [dependencies.arrayref]
+ version = "0.3.5"
+ 
++[dependencies.assert_cmd]
++version = "2.0.16"
++
+ [dependencies.bao]
+ version = "0.12"
+ 
+diff --git a/tests/test.rs b/tests/test.rs
+index f9427bd..48aabca 100644
+--- a/tests/test.rs
++++ b/tests/test.rs
+@@ -1,8 +1,7 @@
+ use duct::cmd;
+ use rand::prelude::*;
+-use std::env::consts::EXE_EXTENSION;
+ use std::fs;
+-use std::path::{Path, PathBuf};
++use std::path::PathBuf;
+ use std::sync::Once;
+ use tempfile::tempdir;
+ 
+@@ -15,10 +14,7 @@ pub fn bao_exe() -> PathBuf {
+             .expect("build failed");
+     });
+ 
+-    Path::new("target")
+-        .join("debug")
+-        .join("bao")
+-        .with_extension(EXE_EXTENSION)
++    assert_cmd::cargo::cargo_bin("bao")
+ }
+ 
+ #[test]
