From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python311Packages.pylint-plugin-utils: refactor
Date: Sat, 20 Jan 2024 16:38:19 +0000
Message-ID: <282373.patch.814f85740eba@nixpkgs.nixlore.dev>
In-Reply-To: <282373@nixpkgs.nixlore.dev>
References: <282373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282373/commits/814f85740eba8d7f1e480028f9abba83c76e8bad
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pylint-plugin-utils/default.nix    | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/pylint-plugin-utils/default.nix b/pkgs/development/python-modules/pylint-plugin-utils/default.nix
index a8cff3800960..25cc23e95472 100644
--- a/pkgs/development/python-modules/pylint-plugin-utils/default.nix
+++ b/pkgs/development/python-modules/pylint-plugin-utils/default.nix
@@ -4,23 +4,28 @@
 , pylint
 , pytestCheckHook
 , pythonOlder
+, setuptools
 , toml
 }:
 
 buildPythonPackage rec {
   pname = "pylint-plugin-utils";
   version = "0.7";
-  format = "setuptools";
+  pyproject = true;
 
   disabled = pythonOlder "3.7";
 
   src = fetchFromGitHub {
     owner = "PyCQA";
-    repo = pname;
-    rev = version;
+    repo = "pylint-plugin-utils";
+    rev = "refs/tags/${version}";
     hash = "sha256-uDsSSUWdlzuQz6umoYLbIotOYNEnLQu041ZZVMRd2ww=";
   };
 
+  nativeBuildInputs = [
+    setuptools
+  ];
+
   propagatedBuildInputs = [
     pylint
     toml
