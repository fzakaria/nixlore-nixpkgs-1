From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] python312Packages.dask-awkward: disable failing tests
Date: Fri, 21 Mar 2025 23:13:30 +0000
Message-ID: <391973.patch.3dca747df57a@nixpkgs.nixlore.dev>
In-Reply-To: <391973@nixpkgs.nixlore.dev>
References: <391973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391973/commits/3dca747df57a51390688f8c9f75e2121fc370476
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/dask-contrib/dask-awkward/issues/573
---
 pkgs/development/python-modules/dask-awkward/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/dask-awkward/default.nix b/pkgs/development/python-modules/dask-awkward/default.nix
index d639f09d883c..6c423a611049 100644
--- a/pkgs/development/python-modules/dask-awkward/default.nix
+++ b/pkgs/development/python-modules/dask-awkward/default.nix
@@ -72,6 +72,11 @@ buildPythonPackage rec {
     "test_basic_root_works"
     # Flaky. https://github.com/dask-contrib/dask-awkward/issues/506.
     "test_distance_behavior"
+
+    # RuntimeError: Attempting to use an asynchronous Client in a synchronous context of `dask.compute`
+    # https://github.com/dask-contrib/dask-awkward/issues/573
+    "test_persist"
+    "test_ravel_fail"
   ];
 
   __darwinAllowLocalNetworking = true;
