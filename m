From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 27/28] python311Packages.flake8-polyfill: modernize
Date: Mon, 12 Aug 2024 02:02:01 +0000
Message-ID: <334030.patch.6586493ba472@nixpkgs.nixlore.dev>
In-Reply-To: <334030@nixpkgs.nixlore.dev>
References: <334030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334030/commits/6586493ba472ebf692c47ad2d8460266daa05586
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/flake8-polyfill/default.nix           | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/flake8-polyfill/default.nix b/pkgs/development/python-modules/flake8-polyfill/default.nix
index 0c912cd7005b..faf3c0bdb030 100644
--- a/pkgs/development/python-modules/flake8-polyfill/default.nix
+++ b/pkgs/development/python-modules/flake8-polyfill/default.nix
@@ -3,6 +3,7 @@
   buildPythonPackage,
   fetchpatch,
   fetchPypi,
+  setuptools,
   flake8,
   mock,
   pep8,
@@ -12,14 +13,16 @@
 buildPythonPackage rec {
   pname = "flake8-polyfill";
   version = "1.0.2";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
     sha256 = "1nlf1mkqw856vi6782qcglqhaacb23khk9wkcgn55npnjxshhjz4";
   };
 
-  propagatedBuildInputs = [ flake8 ];
+  build-system = [ setuptools ];
+
+  dependencies = [ flake8 ];
 
   nativeCheckInputs = [
     mock
@@ -39,7 +42,7 @@ buildPythonPackage rec {
   postPatch = ''
     # Failed: [pytest] section in setup.cfg files is no longer supported, change to [tool:pytest] instead.
     substituteInPlace setup.cfg \
-      --replace pytest 'tool:pytest'
+      --replace-fail pytest 'tool:pytest'
   '';
 
   pythonImportsCheck = [ "flake8_polyfill" ];
