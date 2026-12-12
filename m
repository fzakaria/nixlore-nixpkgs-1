From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.scikit-build-core: 1.0.2 -> 1.1.2
Date: Sat, 12 Dec 2026 18:44:42 +0000
Message-ID: <601466.patch.df26f7e2cede@nixpkgs.nixlore.dev>
In-Reply-To: <601466@nixpkgs.nixlore.dev>
References: <601466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601466/commits/df26f7e2cede3210965bdfebc370bf4ec580321a
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212184442.hthCuJ3E5Lh7PJn4uaumM1drcVMUSSgvjnvg9ihgTns@z>

https://github.com/scikit-build/scikit-build-core/blob/v1.1.2/docs/about/changelog.md

(cherry picked from commit 9eb3a73db01e7ce7a85b697c27357675b5f565fa)
---
 .../python-modules/scikit-build-core/default.nix            | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/scikit-build-core/default.nix b/pkgs/development/python-modules/scikit-build-core/default.nix
index 0834e21b755f..5174cd1e9960 100644
--- a/pkgs/development/python-modules/scikit-build-core/default.nix
+++ b/pkgs/development/python-modules/scikit-build-core/default.nix
@@ -27,14 +27,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "scikit-build-core";
-  version = "1.0.2";
+  version = "1.1.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "scikit-build";
     repo = "scikit-build-core";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-skqX3+jS+lT0zfc5E4ssrZfoZkUrel9WD6a70OX1shg=";
+    hash = "sha256-/t2NEmArJsPmlTnwzLzoFViBUkC9LNEVDbdBAEPcoHg=";
   };
 
   build-system = [
@@ -75,6 +75,8 @@ buildPythonPackage (finalAttrs: {
   disabledTests = [
     # wheel tags generated with wrong system name/version
     "test_wheel_tag"
+    # creates a cmake dir and is surprised it is recognized as a python module
+    "test_cmake_namespace_dir_is_not_a_module"
   ];
 
   disabledTestPaths = [
