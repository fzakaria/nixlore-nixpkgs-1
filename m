From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python312Packages.flaxlib: add update script
Date: Tue, 05 Nov 2024 15:42:02 +0000
Message-ID: <353862.patch.981dbd7f40ca@nixpkgs.nixlore.dev>
In-Reply-To: <353862@nixpkgs.nixlore.dev>
References: <353862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353862/commits/981dbd7f40ca66f0a2d26a749711782f6fb07bff
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/flax/default.nix    | 11 +++++++++++
 pkgs/development/python-modules/flaxlib/default.nix |  4 ++++
 2 files changed, 15 insertions(+)

diff --git a/pkgs/development/python-modules/flax/default.nix b/pkgs/development/python-modules/flax/default.nix
index 92f95f3aef7d..9ee281ed5dba 100644
--- a/pkgs/development/python-modules/flax/default.nix
+++ b/pkgs/development/python-modules/flax/default.nix
@@ -31,6 +31,9 @@
 
   # optional-dependencies
   matplotlib,
+
+  writeScript,
+  tomlq,
 }:
 
 buildPythonPackage rec {
@@ -112,6 +115,14 @@ buildPythonPackage rec {
     "test_vmap_and_cond_passthrough_error" # AssertionError: "at vmap.*'broadcast'.*got axis spec ...
   ];
 
+  passthru = {
+    updateScript = writeScript "update.sh" ''
+      nix-update flax # does not --build by default
+      nix-build . -A flax.src # src is essentially a passthru
+      nix-update flaxlib --version="$(${lib.getExe tomlq} <result/Cargo.toml .something.version)" --commit
+    '';
+  };
+
   meta = {
     description = "Neural network library for JAX";
     homepage = "https://github.com/google/flax";
diff --git a/pkgs/development/python-modules/flaxlib/default.nix b/pkgs/development/python-modules/flaxlib/default.nix
index 2346c6c2cb44..bb49634b6034 100644
--- a/pkgs/development/python-modules/flaxlib/default.nix
+++ b/pkgs/development/python-modules/flaxlib/default.nix
@@ -52,6 +52,10 @@ buildPythonPackage rec {
   # This package does not have tests (yet ?)
   doCheck = false;
 
+  passthru = {
+    inherit (flax) updateScript;
+  };
+
   meta = {
     description = "Rust library used internally by flax";
     homepage = "https://github.com/google/flax/tree/main/flaxlib";
