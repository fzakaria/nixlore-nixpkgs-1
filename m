From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.cvxpy: 1.5.2 -> 1.5.3
Date: Sun, 18 Aug 2024 08:30:36 +0000
Message-ID: <335544.patch.dfe7b7d8b036@nixpkgs.nixlore.dev>
In-Reply-To: <335544@nixpkgs.nixlore.dev>
References: <335544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335544/commits/dfe7b7d8b036d58ef168ba0f172d0d0c723fb567
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/cvxpy/cvxpy/compare/refs/tags/v1.5.2...v1.5.3

Changelog: https://github.com/cvxpy/cvxpy/releases/tag/v1.5.3
---
 .../python-modules/cvxpy/default.nix          | 37 +++++--------------
 1 file changed, 10 insertions(+), 27 deletions(-)

diff --git a/pkgs/development/python-modules/cvxpy/default.nix b/pkgs/development/python-modules/cvxpy/default.nix
index e75ad737db9c..7ed3c7563777 100644
--- a/pkgs/development/python-modules/cvxpy/default.nix
+++ b/pkgs/development/python-modules/cvxpy/default.nix
@@ -4,7 +4,6 @@
   buildPythonPackage,
   pythonOlder,
   fetchFromGitHub,
-  fetchpatch,
 
   # build-system
   numpy,
@@ -27,28 +26,18 @@
 
 buildPythonPackage rec {
   pname = "cvxpy";
-  version = "1.5.2";
+  version = "1.5.3";
   pyproject = true;
 
-  disabled = pythonOlder "3.8";
+  disabled = pythonOlder "3.9";
 
   src = fetchFromGitHub {
     owner = "cvxpy";
     repo = "cvxpy";
     rev = "refs/tags/v${version}";
-    hash = "sha256-g4JVgykGNFT4ZEi5f8hkVjd7eUVJ+LxvPvmiVa86r1Y=";
+    hash = "sha256-6RaEyFckvF3WhbfeffysMB/zt+aU1NU6B7Nm06znt9k=";
   };
 
-  patches = [
-    # Fix invalid uses of the scipy library
-    # https://github.com/cvxpy/cvxpy/pull/2508
-    (fetchpatch {
-      name = "scipy-1-14-compat";
-      url = "https://github.com/cvxpy/cvxpy/pull/2508/commits/c343f4381c69f7e6b51a86b3eee8b42fbdda9d6a.patch";
-      hash = "sha256-SqIdPs9K+GuCLCEJMHUQ+QGWNH5B3tKuwr46tD9Ao2k=";
-    })
-  ];
-
   # we need to patch out numpy version caps from upstream
   postPatch = ''
     substituteInPlace pyproject.toml \
@@ -81,19 +70,13 @@ buildPythonPackage rec {
 
   pytestFlagsArray = [ "cvxpy" ];
 
-  disabledTests =
-    [
-      # Disable the slowest benchmarking tests, cuts test time in half
-      "test_tv_inpainting"
-      "test_diffcp_sdp_example"
-      "test_huber"
-      "test_partial_problem"
-      # https://github.com/cvxpy/cvxpy/issues/2174
-      "test_scipy_mi_time_limit_reached"
-    ]
-    ++ lib.optionals stdenv.isAarch64 [
-      "test_ecos_bb_mi_lp_2" # https://github.com/cvxpy/cvxpy/issues/1241#issuecomment-780912155
-    ];
+  disabledTests = [
+    # Disable the slowest benchmarking tests, cuts test time in half
+    "test_tv_inpainting"
+    "test_diffcp_sdp_example"
+    "test_huber"
+    "test_partial_problem"
+  ];
 
   pythonImportsCheck = [ "cvxpy" ];
 
