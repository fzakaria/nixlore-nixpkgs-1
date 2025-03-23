From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.yamllint: 1.35.1 -> 1.37.0
Date: Sun, 23 Mar 2025 20:23:55 +0000
Message-ID: <392503.patch.87884c7df701@nixpkgs.nixlore.dev>
In-Reply-To: <392503@nixpkgs.nixlore.dev>
References: <392503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392503/commits/87884c7df7010b4e5170960e205f32578c132c78
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/adrienverge/yamllint/compare/refs/tags/v1.35.1...v1.37.0

Changelog: https://github.com/adrienverge/yamllint/blob/v1.37.0/CHANGELOG.rst
---
 .../python-modules/yamllint/default.nix        | 18 +++++++++---------
 1 file changed, 9 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/yamllint/default.nix b/pkgs/development/python-modules/yamllint/default.nix
index f1d80867a9b2..203ad3fe7228 100644
--- a/pkgs/development/python-modules/yamllint/default.nix
+++ b/pkgs/development/python-modules/yamllint/default.nix
@@ -12,21 +12,21 @@
 
 buildPythonPackage rec {
   pname = "yamllint";
-  version = "1.35.1";
+  version = "1.37.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.8";
+  disabled = pythonOlder "3.9";
 
   src = fetchFromGitHub {
     owner = "adrienverge";
     repo = "yamllint";
     tag = "v${version}";
-    hash = "sha256-+7Q2cPl4XElI2IfLAkteifFVTrGkj2IjZk7nPuc6eYM=";
+    hash = "sha256-874VqcJyHMVIvrR3qzL2H7/Hz7qRb7GDWI56SAdCz00=";
   };
 
-  nativeBuildInputs = [ setuptools ];
+  build-system = [ setuptools ];
 
-  propagatedBuildInputs = [
+  dependencies = [
     pyyaml
     pathspec
   ];
@@ -37,6 +37,8 @@ buildPythonPackage rec {
     [
       # test failure reported upstream: https://github.com/adrienverge/yamllint/issues/373
       "test_find_files_recursively"
+      # Issue wih fixture
+      "test_codec_built_in_equivalent"
     ]
     ++ lib.optionals stdenv.hostPlatform.isDarwin [
       # locale tests are broken on BSDs; see https://github.com/adrienverge/yamllint/issues/307
@@ -49,12 +51,10 @@ buildPythonPackage rec {
 
   meta = with lib; {
     description = "Linter for YAML files";
-    mainProgram = "yamllint";
     homepage = "https://github.com/adrienverge/yamllint";
     changelog = "https://github.com/adrienverge/yamllint/blob/v${version}/CHANGELOG.rst";
     license = licenses.gpl3Plus;
-    maintainers = with maintainers; [
-      mikefaille
-    ];
+    maintainers = with maintainers; [ mikefaille ];
+    mainProgram = "yamllint";
   };
 }
