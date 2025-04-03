From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 038/100] python313Packages.mastodon-py: 1.8.1 -> 2.0.1
Date: Thu, 03 Apr 2025 21:35:05 +0000
Message-ID: <395862.patch.d5d09184204d@nixpkgs.nixlore.dev>
In-Reply-To: <395862@nixpkgs.nixlore.dev>
References: <395862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395862/commits/d5d09184204d7d6ed07f321044ba796f7a7e6060
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/halcy/Mastodon.py/compare/1.8.1...v2.0.1

Changelog: https://github.com/halcy/Mastodon.py/blob/v2.0.1/CHANGELOG.rst
---
 .../python-modules/mastodon-py/default.nix    | 21 +++++++------------
 1 file changed, 8 insertions(+), 13 deletions(-)

diff --git a/pkgs/development/python-modules/mastodon-py/default.nix b/pkgs/development/python-modules/mastodon-py/default.nix
index cb2caaf45922..fc46268ecc6a 100644
--- a/pkgs/development/python-modules/mastodon-py/default.nix
+++ b/pkgs/development/python-modules/mastodon-py/default.nix
@@ -9,8 +9,8 @@
   python-dateutil,
   python-magic,
   requests,
-  six,
   pytestCheckHook,
+  pytest-cov-stub,
   pytest-mock,
   pytest-vcr,
   requests-mock,
@@ -19,29 +19,24 @@
 
 buildPythonPackage rec {
   pname = "mastodon-py";
-  version = "1.8.1";
+  version = "2.0.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "halcy";
     repo = "Mastodon.py";
-    tag = version;
-    hash = "sha256-r0AAUjd2MBfZANEpyztMNyaQTlGWvWoUVjJNO1eL218=";
+    tag = "v${version}";
+    hash = "sha256-Sqvn7IIzkGnIjMGek1QS4pLXI+LoKykJsVnr/X1QH7U=";
   };
 
-  postPatch = ''
-    sed -i '/addopts/d' setup.cfg
-  '';
+  build-system = [ setuptools ];
 
-  nativeBuildInputs = [ setuptools ];
-
-  propagatedBuildInputs = [
+  dependencies = [
     blurhash
     decorator
     python-dateutil
     python-magic
     requests
-    six
   ];
 
   optional-dependencies = {
@@ -54,10 +49,10 @@ buildPythonPackage rec {
 
   nativeCheckInputs = [
     pytestCheckHook
+    pytest-cov-stub
     pytest-mock
     pytest-vcr
     requests-mock
-    setuptools
   ] ++ lib.flatten (builtins.attrValues optional-dependencies);
 
   disabledTests = [
@@ -70,7 +65,7 @@ buildPythonPackage rec {
   pythonImportsCheck = [ "mastodon" ];
 
   meta = with lib; {
-    changelog = "https://github.com/halcy/Mastodon.py/blob/${src.rev}/CHANGELOG.rst";
+    changelog = "https://github.com/halcy/Mastodon.py/blob/${src.tag}/CHANGELOG.rst";
     description = "Python wrapper for the Mastodon API";
     homepage = "https://github.com/halcy/Mastodon.py";
     license = licenses.mit;
