From: =?utf-8?q?Oliv=C3=A9r_Falvai?= <ofalvai@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] deno: disable tests that cause SIGSEGV on x86_64-linux
Date: Tue, 17 Jun 2025 17:47:55 +0000
Message-ID: <417619.patch.22d69437cdbc@nixpkgs.nixlore.dev>
In-Reply-To: <417619@nixpkgs.nixlore.dev>
References: <417619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417619/commits/22d69437cdbce37bbf9665b5ef55200d377d2c76
X-GitHub-Login: ofalvai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/deno/package.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/de/deno/package.nix b/pkgs/by-name/de/deno/package.nix
index 70867f3ac95f..cf583ae6cbd7 100644
--- a/pkgs/by-name/de/deno/package.nix
+++ b/pkgs/by-name/de/deno/package.nix
@@ -123,18 +123,13 @@ rustPlatform.buildRustPackage (finalAttrs: {
   cargoTestFlags =
     [
       "--test integration_tests"
+      "--lib" # unit tests
       # Test targets not included here:
       # - node_compat: there are tons of network access in them and it's not trivial to skip test cases.
       # - specs: this target uses a custom test harness that doesn't implement the --skip flag.
       #   refs:
       #   - https://github.com/denoland/deno/blob/2212d7d814914e43f43dfd945ee24197f50fa6fa/tests/Cargo.toml#L25
       #   - https://github.com/denoland/file_test_runner/blob/9c78319a4e4c6180dde0e9e6c2751017176e65c9/src/collection/mod.rs#L49
-    ]
-    ++ lib.optionals (!(stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isx86_64)) [
-      # Crashes with SIGSEGV on linux-x86_64
-      # Maybe related to https://github.com/denoland/rusty_v8/issues/1381
-      # or https://github.com/denoland/deno_core/issues/1091?
-      "--lib" # unit tests
     ];
   checkFlags =
     [
@@ -175,6 +170,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
       "--skip=watcher"
       "--skip=node_unit_tests::_fs_watch_test"
       "--skip=js_unit_tests::fs_events_test"
+    ]
+    ++ lib.optionals (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isx86_64) [
+      # These tests lead to SIGSEGV on x86_64-linux
+      "--skip=ops::tests::tcp_set_keepalive"
+      "--skip=ops::ipc::impl_::tests::ipc_serialization"
     ];
 
   __darwinAllowLocalNetworking = true;
