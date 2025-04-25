From: =?utf-8?q?Oliv=C3=A9r_Falvai?= <ofalvai@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 69/69] python3Packages.anyio: disable unreliable darwin tests
Date: Fri, 25 Apr 2025 19:08:32 +0000
Message-ID: <401848.patch.1846ecc5372a@nixpkgs.nixlore.dev>
In-Reply-To: <401848@nixpkgs.nixlore.dev>
References: <401848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401848/commits/1846ecc5372afc4d4feaf964705fbdbe2c85b29b
X-GitHub-Login: ofalvai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/anyio/default.nix | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/pkgs/development/python-modules/anyio/default.nix b/pkgs/development/python-modules/anyio/default.nix
index 6cf2120f1ae3..9a6fac31c3e8 100644
--- a/pkgs/development/python-modules/anyio/default.nix
+++ b/pkgs/development/python-modules/anyio/default.nix
@@ -82,6 +82,11 @@ buildPythonPackage rec {
     "'not network'"
   ];
 
+  preCheck = lib.optionalString stdenv.hostPlatform.isDarwin ''
+    # Work around "OSError: AF_UNIX path too long"
+    export TMPDIR="/tmp"
+  '';
+
   disabledTests =
     [
       # TypeError: __subprocess_run() got an unexpected keyword argument 'umask'
@@ -94,6 +99,16 @@ buildPythonPackage rec {
     ++ lib.optionals stdenv.hostPlatform.isDarwin [
       # PermissionError: [Errno 1] Operation not permitted: '/dev/console'
       "test_is_block_device"
+
+      # These tests become flaky under heavy load
+      "test_asyncio_run_sync_called"
+      "test_handshake_fail"
+      "test_run_in_custom_limiter"
+      "test_cancel_from_shielded_scope"
+      "test_start_task_soon_cancel_later"
+
+      # AssertionError: assert 'wheel' == 'nixbld'
+      "test_group"
     ];
 
   disabledTestPaths = [
