From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] cargo: Add a withCommands builder for cargo subcommand wrapper.
Date: Tue, 24 Jun 2025 19:50:23 +0000
Message-ID: <419668.patch.2a29f3f00531@nixpkgs.nixlore.dev>
In-Reply-To: <419668@nixpkgs.nixlore.dev>
References: <419668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419668/commits/2a29f3f0053167c85c77dba4b358a8a3bdb81d7b
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/rust/cargo.nix     |  6 +++++
 .../compilers/rust/make-cargo-wrapper.nix     | 23 +++++++++++++++++++
 2 files changed, 29 insertions(+)
 create mode 100644 pkgs/development/compilers/rust/make-cargo-wrapper.nix

diff --git a/pkgs/development/compilers/rust/cargo.nix b/pkgs/development/compilers/rust/cargo.nix
index d025d47be128..17d0a76e309a 100644
--- a/pkgs/development/compilers/rust/cargo.nix
+++ b/pkgs/development/compilers/rust/cargo.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   pkgsHostHost,
+  callPackage,
   file,
   curl,
   pkg-config,
@@ -36,6 +37,11 @@ rustPlatform.buildRustPackage.override
       passthru = {
         rustc = rustc;
         inherit (rustc.unwrapped) tests;
+
+        # cargo.withCommands (c: [ c.cargo-fuzz c.cargo-vet c.cargo-pgo ]);
+        withCommands = callPackage ./make-cargo-wrapper.nix {
+          cargoSubcommands = lib.filterAttrs (name: _: lib.hasPrefix "cargo-" name) pkgsHostHost;
+        };
       };
 
       # changes hash of vendor directory otherwise
diff --git a/pkgs/development/compilers/rust/make-cargo-wrapper.nix b/pkgs/development/compilers/rust/make-cargo-wrapper.nix
new file mode 100644
index 000000000000..b2aae7fa25c0
--- /dev/null
+++ b/pkgs/development/compilers/rust/make-cargo-wrapper.nix
@@ -0,0 +1,23 @@
+{
+  lib,
+  runCommand,
+  cargo,
+  makeBinaryWrapper,
+  cargoSubcommands,
+}:
+
+lib.makeOverridable (
+  subcommands: f:
+  runCommand "cargo-wrapper"
+    {
+      inherit (cargo) version meta;
+      buildInputs = [
+        makeBinaryWrapper
+      ];
+    }
+    ''
+      mkdir -p "$out/bin"
+      makeWrapper "${lib.getExe cargo}" "$out/bin/cargo" \
+        --prefix PATH : ${lib.makeBinPath (f subcommands)}
+    ''
+) cargoSubcommands
