From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] python312Packages.swh-objstorage: disable flaky test on `aarch64-linux`
Date: Wed, 02 Apr 2025 17:42:20 +0000
Message-ID: <395541.patch.e36e604d79d4@nixpkgs.nixlore.dev>
In-Reply-To: <395541@nixpkgs.nixlore.dev>
References: <395541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395541/commits/e36e604d79d4cb371bd38b3ad486dd190c9d33bd
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/swh-objstorage/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/python-modules/swh-objstorage/default.nix b/pkgs/development/python-modules/swh-objstorage/default.nix
index 478bc7e07bdf..6672a3054cdb 100644
--- a/pkgs/development/python-modules/swh-objstorage/default.nix
+++ b/pkgs/development/python-modules/swh-objstorage/default.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   buildPythonPackage,
   fetchFromGitLab,
   setuptools,
@@ -102,6 +103,11 @@ buildPythonPackage rec {
     util-linux
   ] ++ psycopg.optional-dependencies.pool;
 
+  disabledTests = lib.optionals (stdenv.hostPlatform.isAarch64 && stdenv.hostPlatform.isLinux) [
+    # FAILED swh/objstorage/tests/test_objstorage_winery.py::test_winery_leaky_bucket_tick - assert 1 == 0
+    "test_winery_leaky_bucket_tick"
+  ];
+
   meta = {
     description = "Content-addressable object storage for the Software Heritage project";
     homepage = "https://gitlab.softwareheritage.org/swh/devel/swh-objstorage";
