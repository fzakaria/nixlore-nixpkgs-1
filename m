From: "Hariom Narang" <hariom.2711@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] made EXPR_PATH point to local instead of store
Date: Sun, 12 Nov 2023 12:44:03 +0000
Message-ID: <267048.patch.ca97497bfdd7@nixpkgs.nixlore.dev>
In-Reply-To: <267048@nixpkgs.nixlore.dev>
References: <267048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267048/commits/ca97497bfdd7adf39759f785845d60cefc165027
X-GitHub-Login: narang99
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- we need this behavior in dev shell
- the main build still uses the store file
---
 pkgs/test/nixpkgs-check-by-name/default.nix | 6 +++---
 pkgs/test/nixpkgs-check-by-name/src/eval.rs | 3 ++-
 2 files changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/test/nixpkgs-check-by-name/default.nix b/pkgs/test/nixpkgs-check-by-name/default.nix
index 3469319c29c1..fc24b1fd3398 100644
--- a/pkgs/test/nixpkgs-check-by-name/default.nix
+++ b/pkgs/test/nixpkgs-check-by-name/default.nix
@@ -8,7 +8,7 @@
   makeWrapper,
 }:
 let
-  runtimeExprPath = "${./src/eval.nix}";
+  runtimeExprPath = ./src/eval.nix;
   package =
     rustPlatform.buildRustPackage {
       name = "nixpkgs-check-by-name";
@@ -20,7 +20,7 @@ let
         clippy
         makeWrapper
       ];
-      env.NIX_CHECK_BY_NAME_EXPR_PATH = runtimeExprPath;
+      env.NIX_CHECK_BY_NAME_EXPR_PATH = "${runtimeExprPath}";
       # Needed to make Nix evaluation work inside the nix build
       preCheck = ''
         export TEST_ROOT=$(pwd)/test-tmp
@@ -43,7 +43,7 @@ let
           --set NIX_CHECK_BY_NAME_EXPR_PATH "$NIX_CHECK_BY_NAME_EXPR_PATH"
       '';
       passthru.shell = mkShell {
-        env.NIX_CHECK_BY_NAME_EXPR_PATH = runtimeExprPath;
+        env.NIX_CHECK_BY_NAME_EXPR_PATH = toString runtimeExprPath;
         inputsFrom = [ package ];
       };
     };
diff --git a/pkgs/test/nixpkgs-check-by-name/src/eval.rs b/pkgs/test/nixpkgs-check-by-name/src/eval.rs
index e8ef50bb6db7..161d013374e7 100644
--- a/pkgs/test/nixpkgs-check-by-name/src/eval.rs
+++ b/pkgs/test/nixpkgs-check-by-name/src/eval.rs
@@ -58,7 +58,8 @@ pub fn check_values(
         attrs_file_path.display()
     ))?;
 
-    let expr_path = std::env::var("NIX_CHECK_BY_NAME_EXPR_PATH")?;
+    let expr_path = std::env::var("NIX_CHECK_BY_NAME_EXPR_PATH")
+        .context("Could not get environment variable NIX_CHECK_BY_NAME_EXPR_PATH")?;
     // With restrict-eval, only paths in NIX_PATH can be accessed, so we explicitly specify the
     // ones needed needed
     let mut command = process::Command::new("nix-instantiate");
