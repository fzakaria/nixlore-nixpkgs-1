From: "Yuriy Taraday" <yuriy.taraday@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.tsfresh: 0.20.3 -> 0.21.0
Date: Thu, 10 Jul 2025 16:53:34 +0000
Message-ID: <424102.patch.50918a7b0c32@nixpkgs.nixlore.dev>
In-Reply-To: <424102@nixpkgs.nixlore.dev>
References: <424102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424102/commits/50918a7b0c3236ec897f793cc9778e9ad4a26de6
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/blue-yonder/tsfresh/blob/refs/tags/v0.21.0/CHANGES.rst

* disable tests on Python verions where pandas-daatareader doesn't work
* add dependency on pywavelets that fixes incompatibility with the
  current version of scipy

(cherry picked from commit 7835da5393b3c0adecb66ce20f8bbbf68b975ab1)
---
 .../python-modules/tsfresh/default.nix            | 15 +++++++++++----
 1 file changed, 11 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/tsfresh/default.nix b/pkgs/development/python-modules/tsfresh/default.nix
index 3b8b7d75c447..923ee425a873 100644
--- a/pkgs/development/python-modules/tsfresh/default.nix
+++ b/pkgs/development/python-modules/tsfresh/default.nix
@@ -24,11 +24,13 @@
   ipython,
   notebook,
   pandas-datareader,
+  setuptools,
+  pywavelets,
 }:
 
 buildPythonPackage rec {
   pname = "tsfresh";
-  version = "0.20.3";
+  version = "0.21.0";
   pyproject = true;
 
   disabled = pythonOlder "3.7";
@@ -36,8 +38,8 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "blue-yonder";
     repo = "tsfresh";
-    rev = "refs/tags/v${version}";
-    hash = "sha256-Lw70PDiRVPiTzpnbfKSo7jjfBitCePSy15QL0z7+bMg=";
+    tag = "v${version}";
+    hash = "sha256-XwNCI1J/Z6w7nq59s9rSN4eVGgrMDQjPpGFy9SxrTn0=";
   };
 
   patches = [
@@ -47,6 +49,7 @@ buildPythonPackage rec {
   ];
 
   dependencies = [
+    setuptools
     requests
     numpy
     pandas
@@ -59,8 +62,12 @@ buildPythonPackage rec {
     distributed
     stumpy
     cloudpickle
+    pywavelets
   ] ++ dask.optional-dependencies.dataframe;
 
+  # python-datareader is disabled on Python 3.12+ and is require only for checks.
+  doCheck = !pandas-datareader.disabled;
+
   nativeCheckInputs = [
     pytestCheckHook
     pytest-xdist
@@ -98,7 +105,7 @@ buildPythonPackage rec {
     description = "Automatic extraction of relevant features from time series";
     mainProgram = "run_tsfresh";
     homepage = "https://github.com/blue-yonder/tsfresh";
-    changelog = "https://github.com/blue-yonder/tsfresh/blob/${src.rev}/CHANGES.rst";
+    changelog = "https://github.com/blue-yonder/tsfresh/blob/${src.tag}/CHANGES.rst";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ mbalatsko ];
   };
