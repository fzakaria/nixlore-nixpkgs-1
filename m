From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.hieroglyph: fix build failure
Date: Thu, 01 May 2025 22:47:13 +0000
Message-ID: <403481.patch.ec8b25b65294@nixpkgs.nixlore.dev>
In-Reply-To: <403481@nixpkgs.nixlore.dev>
References: <403481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403481/commits/ec8b25b652947c7caf661503c18f7a3558e18c2a
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/hieroglyph/default.nix     | 51 ++++++++++++++++---
 1 file changed, 43 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/hieroglyph/default.nix b/pkgs/development/python-modules/hieroglyph/default.nix
index 30670a8716c2..848bb9cac979 100644
--- a/pkgs/development/python-modules/hieroglyph/default.nix
+++ b/pkgs/development/python-modules/hieroglyph/default.nix
@@ -1,23 +1,58 @@
 {
   lib,
-  fetchPypi,
   buildPythonPackage,
-  isPy27,
+  fetchFromGitHub,
+  fetchpatch,
+
+  # build-system
+  setuptools,
+
+  # dependencies
   sphinx,
 }:
 
 buildPythonPackage rec {
   pname = "hieroglyph";
   version = "2.1.0";
-  format = "setuptools";
-  disabled = isPy27; # python2 compatible sphinx is too low
 
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "b4b5db13a9d387438e610c2ca1d81386ccd206944d9a9dd273f21874486cddaf";
+  src = fetchFromGitHub {
+    owner = "nyergler";
+    repo = "hieroglyph";
+    tag = "hieroglyph-${version}";
+    hash = "sha256-nr5cHF0Lg2mjQvnOoM5HCmMUiGh1QOeTD0nc8BvCBOE=";
   };
 
-  propagatedBuildInputs = [ sphinx ];
+  pyproject = true;
+
+  build-system = [ setuptools ];
+
+  patches = [
+    # https://github.com/nyergler/hieroglyph/pull/177hieroglyph-quickstart
+    (fetchpatch {
+      name = "hieroglyph-upgrade-versioneer";
+      url = "https://github.com/nyergler/hieroglyph/commit/9cebee269ac10964b2436c0204156b7bd620a3d4.patch";
+      hash = "sha256-ZvU7uASU727/NUAW8I7k9idzMpEdnuwRshdHm2/GQ3w=";
+    })
+    # https://github.com/nyergler/hieroglyph/pull/174
+    (fetchpatch {
+      name = "hieroglyph-slide-builder-type-error";
+      url = "https://github.com/nyergler/hieroglyph/pull/174/commits/d75c550f797e3635d33db11f50968755288962a7.patch";
+      hash = "sha256-qNQVgWL9jy0cwtxKUbWi3Qc77RU2H3raN0BzBjDk9C8=";
+    })
+  ];
+
+  # load_additional_themes has been deprecated, need to use its deprecated name
+  postPatch = ''
+    substituteInPlace src/hieroglyph/builder.py \
+      --replace-fail "theme_factory.load_additional_themes" "theme_factory._load_additional_themes"
+  '';
+
+  dependencies = [
+    setuptools
+    sphinx
+  ];
+
+  pythonImportsCheck = [ "hieroglyph" ];
 
   # all tests fail; don't know why:
   # test_absolute_paths_made_relative (hieroglyph.tests.test_path_fixing.PostProcessImageTests) ... ERROR
