From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] convert-to-import-cargo-lock: convert to callPackage style and wrap program
Date: Sun, 14 Jul 2024 05:44:12 +0000
Message-ID: <327018.patch.17f7e5d1a36b@nixpkgs.nixlore.dev>
In-Reply-To: <327018@nixpkgs.nixlore.dev>
References: <327018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327018/commits/17f7e5d1a36bf14ca67a1f07de7604722d26edd3
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../scripts/convert-to-import-cargo-lock.sh   |  6 +--
 .../convert-to-import-cargo-lock/.gitignore   |  1 -
 .../convert-to-import-cargo-lock/default.nix  | 20 ++------
 .../convert-to-import-cargo-lock/package.nix  | 51 +++++++++++++++++++
 .../convert-to-import-cargo-lock/shell.nix    | 17 +------
 5 files changed, 60 insertions(+), 35 deletions(-)
 delete mode 100644 maintainers/scripts/convert-to-import-cargo-lock/.gitignore
 create mode 100644 maintainers/scripts/convert-to-import-cargo-lock/package.nix

diff --git a/maintainers/scripts/convert-to-import-cargo-lock.sh b/maintainers/scripts/convert-to-import-cargo-lock.sh
index b38825d4d3e0..769d196c4d40 100755
--- a/maintainers/scripts/convert-to-import-cargo-lock.sh
+++ b/maintainers/scripts/convert-to-import-cargo-lock.sh
@@ -1,4 +1,4 @@
 #!/usr/bin/env nix-shell
-#!nix-shell -I nixpkgs=. -i bash -p "import ./maintainers/scripts/convert-to-import-cargo-lock" nix-prefetch-git
-
-convert-to-import-cargo-lock "$@"
+#!nix-shell -I nixpkgs=. -i bash -p "import maintainers/scripts/convert-to-import-cargo-lock { }"
+# The tool must be ran from the root directory of 'nixpkgs' repository.
+exec convert-to-import-cargo-lock "$@"
diff --git a/maintainers/scripts/convert-to-import-cargo-lock/.gitignore b/maintainers/scripts/convert-to-import-cargo-lock/.gitignore
deleted file mode 100644
index ea8c4bf7f35f..000000000000
--- a/maintainers/scripts/convert-to-import-cargo-lock/.gitignore
+++ /dev/null
@@ -1 +0,0 @@
-/target
diff --git a/maintainers/scripts/convert-to-import-cargo-lock/default.nix b/maintainers/scripts/convert-to-import-cargo-lock/default.nix
index f4c1f553d64f..81e127dd149a 100644
--- a/maintainers/scripts/convert-to-import-cargo-lock/default.nix
+++ b/maintainers/scripts/convert-to-import-cargo-lock/default.nix
@@ -1,16 +1,4 @@
-with import ../../../. { };
-
-rustPlatform.buildRustPackage {
-  name = "convert-to-import-cargo-lock";
-
-  src = lib.cleanSourceWith {
-    src = ./.;
-    filter = name: type:
-      let
-        name' = builtins.baseNameOf name;
-      in
-      name' != "default.nix" && name' != "target";
-  };
-
-  cargoLock.lockFile = ./Cargo.lock;
-}
+{
+  pkgs ? import ../../../. { },
+}:
+pkgs.callPackage ./package.nix { }
diff --git a/maintainers/scripts/convert-to-import-cargo-lock/package.nix b/maintainers/scripts/convert-to-import-cargo-lock/package.nix
new file mode 100644
index 000000000000..fb6c703b0a5c
--- /dev/null
+++ b/maintainers/scripts/convert-to-import-cargo-lock/package.nix
@@ -0,0 +1,51 @@
+{
+  lib,
+  stdenv,
+  makeWrapper,
+  mkShell,
+  rustPlatform,
+  clippy,
+  rustfmt,
+  libiconv,
+  nix,
+  nix-prefetch-git,
+}:
+
+let
+  convert-to-import-cargo-lock = rustPlatform.buildRustPackage {
+    name = "convert-to-import-cargo-lock";
+
+    src = lib.fileset.toSource {
+      root = ./.;
+      fileset = lib.fileset.unions [
+        ./Cargo.lock
+        ./Cargo.toml
+        ./src/main.rs
+      ];
+    };
+
+    nativeBuildInputs = [ makeWrapper ];
+
+    # This tool makes use of `nix` (and its helpers) and `nix-prefetch-git`.
+    postInstall = ''
+      wrapProgram $out/bin/convert-to-import-cargo-lock \
+        --suffix PATH : ${
+          lib.makeBinPath [
+            nix
+            nix-prefetch-git
+          ]
+        }
+    '';
+
+    cargoLock.lockFile = ./Cargo.lock;
+
+    passthru.shell = mkShell {
+      inputsFrom = [ convert-to-import-cargo-lock ];
+      packages = [
+        clippy
+        rustfmt
+      ] ++ lib.optional stdenv.isDarwin libiconv;
+    };
+  };
+in
+convert-to-import-cargo-lock
diff --git a/maintainers/scripts/convert-to-import-cargo-lock/shell.nix b/maintainers/scripts/convert-to-import-cargo-lock/shell.nix
index fc2e2348309d..3f2c81bcf1b2 100644
--- a/maintainers/scripts/convert-to-import-cargo-lock/shell.nix
+++ b/maintainers/scripts/convert-to-import-cargo-lock/shell.nix
@@ -1,17 +1,4 @@
 {
-  pkgs ? import ../../.. { },
+  convert-to-import-cargo-lock ? import ./default.nix { },
 }:
-let
-  inherit (pkgs) lib stdenv mkShell;
-in
-mkShell {
-  packages =
-    with pkgs;
-    [
-      rustc
-      cargo
-      clippy
-      rustfmt
-    ]
-    ++ lib.optional stdenv.isDarwin pkgs.libiconv;
-}
+convert-to-import-cargo-lock.shell
