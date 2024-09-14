From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.great-tables: cleaning
Date: Sat, 14 Sep 2024 16:17:23 +0000
Message-ID: <341873.patch.32e96c923e23@nixpkgs.nixlore.dev>
In-Reply-To: <341873@nixpkgs.nixlore.dev>
References: <341873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341873/commits/32e96c923e2326a9d2036b1bebb11b0d6b927bf8
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/great-tables/default.nix     | 17 ++++++++++-------
 1 file changed, 10 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/great-tables/default.nix b/pkgs/development/python-modules/great-tables/default.nix
index c3dabbc8233e..a16f0328b3ba 100644
--- a/pkgs/development/python-modules/great-tables/default.nix
+++ b/pkgs/development/python-modules/great-tables/default.nix
@@ -1,24 +1,29 @@
 {
   lib,
   buildPythonPackage,
-  pythonOlder,
   fetchFromGitHub,
+
+  # build-system
   setuptools,
   setuptools-scm,
-  pytestCheckHook,
-  pytest-cov-stub,
+
+  # dependencies
   babel,
   commonmark,
   htmltools,
   importlib-metadata,
   importlib-resources,
-  ipykernel,
-  ipython,
   numpy,
   typing-extensions,
+
+  # tests
+  ipykernel,
+  ipython,
   pandas,
   polars,
   pyarrow,
+  pytestCheckHook,
+  pytest-cov-stub,
   requests,
   syrupy,
 }:
@@ -28,8 +33,6 @@ buildPythonPackage rec {
   version = "0.11.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.9";
-
   src = fetchFromGitHub {
     owner = "posit-dev";
     repo = "great-tables";
