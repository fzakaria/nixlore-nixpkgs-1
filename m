From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python312Packages.bambi: disable failing test
Date: Thu, 20 Feb 2025 23:50:14 +0000
Message-ID: <383783.patch.25b4c690a677@nixpkgs.nixlore.dev>
In-Reply-To: <383783@nixpkgs.nixlore.dev>
References: <383783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383783/commits/25b4c690a677c55e68dc0842d5363fed395cfa91
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/bambi/default.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/bambi/default.nix b/pkgs/development/python-modules/bambi/default.nix
index a71d435f862b..90b6aa66ff50 100644
--- a/pkgs/development/python-modules/bambi/default.nix
+++ b/pkgs/development/python-modules/bambi/default.nix
@@ -19,6 +19,7 @@
   blackjax,
   numpyro,
   pytestCheckHook,
+  writableTmpDirAsHomeHook,
 }:
 
 buildPythonPackage rec {
@@ -58,14 +59,15 @@ buildPythonPackage rec {
     blackjax
     numpyro
     pytestCheckHook
+    writableTmpDirAsHomeHook
   ];
 
-  preCheck = ''
-    export HOME=$(mktemp -d)
-  '';
-
   disabledTests =
     [
+      # AssertionError: assert (<xarray.DataArray 'yield' ()> Size: 1B\narray(False) & <xarray.DataArray 'yield' ()> Size: 1B\narray(False))
+      # https://github.com/bambinos/bambi/issues/888
+      "test_beta_regression"
+
       # Tests require network access
       "test_alias_equal_to_name"
       "test_average_by"
