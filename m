From: "Andrew Marshall" <andrew@johnandrewmarshall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.crate: skip broken tests
Date: Sun, 25 Feb 2024 19:50:25 +0000
Message-ID: <291423.patch.2fd809290c92@nixpkgs.nixlore.dev>
In-Reply-To: <291423@nixpkgs.nixlore.dev>
References: <291423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291423/commits/2fd809290c921964018316aba058b05dd44961e8
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failing since Pandas update, see [Hydra build][1]. This is sort of fixed in
upstream (see [commit][2]), but is unreleased and also requires adding
pueblo (not in nixpkgs) and its dependents (at least one not in
nixpkgs needed for Python <3.11 only). Punt dealing with that till
updating this package, and make it complain at that time.

[1]: https://hydra.nixos.org/build/251074103
[2]: https://github.com/crate/crate-python/commit/db7ba4d0e1f4f4087739a8f9ebe1d71946333979
---
 pkgs/development/python-modules/crate/default.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/crate/default.nix b/pkgs/development/python-modules/crate/default.nix
index fe60eceb93c8..40033b691af6 100644
--- a/pkgs/development/python-modules/crate/default.nix
+++ b/pkgs/development/python-modules/crate/default.nix
@@ -46,7 +46,12 @@ buildPythonPackage rec {
     "test_dynamic_http_port"
     "test_environment_variables"
     "test_verbosity"
-  ];
+  ] ++ (lib.optionals (lib.versionOlder version "0.35.3") [
+    # the following tests require older Pandas, in a future version they will not
+    # https://github.com/crate/crate-python/commit/db7ba4d0e1f4f4087739a8f9ebe1d71946333979
+    "test_bulk_save_dask"
+    "test_bulk_save_pandas"
+  ]);
 
   disabledTestPaths = [
     # imports setuptools.ssl_support, which doesn't exist anymore
