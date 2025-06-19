From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xcp: fix build on darwin
Date: Thu, 19 Jun 2025 12:26:38 +0000
Message-ID: <418144.patch.257439de746a@nixpkgs.nixlore.dev>
In-Reply-To: <418144@nixpkgs.nixlore.dev>
References: <418144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418144/commits/257439de746afe631d5df5174bdf932adc530a60
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Michael Hoang <enzime@users.noreply.github.com>
---
 pkgs/by-name/xc/xcp/package.nix | 26 +++++++++++++++++++++++++-
 1 file changed, 25 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/xc/xcp/package.nix b/pkgs/by-name/xc/xcp/package.nix
index df3bf25ee049..fe4f5d39bd16 100644
--- a/pkgs/by-name/xc/xcp/package.nix
+++ b/pkgs/by-name/xc/xcp/package.nix
@@ -5,6 +5,7 @@
   acl,
   nix-update-script,
   installShellFiles,
+  stdenv,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -22,7 +23,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   nativeBuildInputs = [ installShellFiles ];
 
-  checkInputs = [ acl ];
+  checkInputs = lib.optionals stdenv.isLinux [ acl ];
 
   # disable tests depending on special filesystem features
   checkNoDefaultFeatures = true;
@@ -35,6 +36,29 @@ rustPlatform.buildRustPackage (finalAttrs: {
     "test_no_perms"
   ];
 
+  # had concurrency issues on 64 cores, also tests are quite fast compared to build
+  dontUseCargoParallelTests = true;
+  checkFlags = lib.optionals stdenv.isDarwin [
+    # ---- test_socket_file::test_with_parallel_file_driver stdout ----
+    # STDOUT: 12:20:56 [WARN] Socket copy not supported by this OS: /private/tmp/nix-build-xcp-0.24.1.drv-0/source/targ>
+    #
+    # STDERR:
+    #
+    # thread 'test_socket_file::test_with_parallel_file_driver' panicked at tests/common.rs:1149:5:
+    # assertion failed: to.exists()
+    # note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
+    "--skip=test_socket_file::test_with_parallel_file_driver"
+
+    # ---- test_sockets_dir::test_with_parallel_file_driver stdout ----
+    # STDOUT: 12:20:56 [WARN] Socket copy not supported by this OS: /private/tmp/nix-build-xcp-0.24.1.drv-0/source/targ>
+    #
+    # STDERR:
+    #
+    # thread 'test_sockets_dir::test_with_parallel_file_driver' panicked at tests/common.rs:1178:5:
+    # assertion failed: to.exists()
+    "--skip=test_sockets_dir::test_with_parallel_file_driver"
+  ];
+
   postInstall = ''
     installShellCompletion --cmd xcp \
       --bash completions/xcp.bash \
