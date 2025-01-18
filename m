From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/39] python3Packages.joblib: disable tests that assume strictatime mount
Date: Sat, 18 Jan 2025 21:05:50 +0000
Message-ID: <374888.patch.671bb2a1523e@nixpkgs.nixlore.dev>
In-Reply-To: <374888@nixpkgs.nixlore.dev>
References: <374888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374888/commits/671bb2a1523e573f441e8357855f9fa9d325f1b1
X-GitHub-Login: ofalvai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The memory module of the library - and its tests - assume that atimes
are updated on each access to a file.

At least on Darwin, the default mount is without strictatime option for
/private/tmp, which makes the tests fails when nix build is executed.
---
 pkgs/development/python-modules/joblib/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/joblib/default.nix b/pkgs/development/python-modules/joblib/default.nix
index 0cd4182d4241..7b5154d905e9 100644
--- a/pkgs/development/python-modules/joblib/default.nix
+++ b/pkgs/development/python-modules/joblib/default.nix
@@ -50,6 +50,7 @@ buildPythonPackage rec {
       "test_disk_used" # test_disk_used is broken: https://github.com/joblib/joblib/issues/57
       "test_parallel_call_cached_function_defined_in_jupyter" # jupyter not available during tests
       "test_nested_parallel_warnings" # tests is flaky under load
+      "test_memory" # tests - and the module itself - assume strictatime mount for build directory
     ]
     ++ lib.optionals stdenv.hostPlatform.isDarwin [
       "test_dispatch_multiprocessing" # test_dispatch_multiprocessing is broken only on Darwin.
