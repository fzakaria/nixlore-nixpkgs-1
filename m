From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python312Packages.spyder-kernels: 2.5.2 -> 3.0.0
Date: Tue, 03 Sep 2024 06:56:25 +0000
Message-ID: <339189.patch.5ab6f283a63f@nixpkgs.nixlore.dev>
In-Reply-To: <339189@nixpkgs.nixlore.dev>
References: <339189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339189/commits/5ab6f283a63fcae08091f07ffa07f5f9774affe6
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/spyder-ide/spyder-kernels/blob/v3.0.0/CHANGELOG.md
---
 .../python-modules/spyder-kernels/default.nix | 22 +++++++++----------
 1 file changed, 11 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/python-modules/spyder-kernels/default.nix b/pkgs/development/python-modules/spyder-kernels/default.nix
index f872e2d2bcee..46bf6bb70bb2 100644
--- a/pkgs/development/python-modules/spyder-kernels/default.nix
+++ b/pkgs/development/python-modules/spyder-kernels/default.nix
@@ -1,14 +1,16 @@
 {
   lib,
   buildPythonPackage,
+  fetchFromGitHub,
+
+  # build-system
   setuptools,
+
+  # dependencies
   cloudpickle,
-  fetchPypi,
   ipykernel,
   ipython,
   jupyter-client,
-  packaging,
-  pythonOlder,
   pyxdg,
   pyzmq,
   wurlitzer,
@@ -16,15 +18,14 @@
 
 buildPythonPackage rec {
   pname = "spyder-kernels";
-  version = "2.5.2";
+  version = "3.0.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.7";
-
-  src = fetchPypi {
-    pname = "spyder_kernels";
-    inherit version;
-    hash = "sha256-cfJSkA4CsDlIIMxwSfie1yUkP2/M9kC3bdMpIDxBOWA=";
+  src = fetchFromGitHub {
+    owner = "spyder-ide";
+    repo = "spyder-kernels";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-oyPgujvaj2tqouZKuMVDq3gxm0GNrKmeUWqUFUkEMB4=";
   };
 
   build-system = [ setuptools ];
@@ -34,7 +35,6 @@ buildPythonPackage rec {
     ipykernel
     ipython
     jupyter-client
-    packaging
     pyxdg
     pyzmq
     wurlitzer
