From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python312Packages.cvelib: refactor
Date: Thu, 16 May 2024 01:51:05 +0000
Message-ID: <312096.patch.a958ef6f8338@nixpkgs.nixlore.dev>
In-Reply-To: <312096@nixpkgs.nixlore.dev>
References: <312096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312096/commits/a958ef6f83386d149c82dfcc33e40f6c71b352fc
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/cvelib/default.nix          | 18 +++++++++++++++---
 1 file changed, 15 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/cvelib/default.nix b/pkgs/development/python-modules/cvelib/default.nix
index 1c5fc15b94b9..72abff8eccfa 100644
--- a/pkgs/development/python-modules/cvelib/default.nix
+++ b/pkgs/development/python-modules/cvelib/default.nix
@@ -1,19 +1,20 @@
 { lib
 , buildPythonPackage
 , click
+, cve
 , fetchFromGitHub
 , jsonschema
 , pytestCheckHook
 , pythonOlder
 , requests
+, setuptools
 , testers
-, cve
 }:
 
 buildPythonPackage rec {
   pname = "cvelib";
   version = "1.4.0";
-  format = "setuptools";
+  pyproject = true;
 
   disabled = pythonOlder "3.7";
 
@@ -24,7 +25,17 @@ buildPythonPackage rec {
     hash = "sha256-nj5bkep8jYJE1qh2zNxivjKOpHj93UZ8bU+qNs2On8s=";
   };
 
-  propagatedBuildInputs = [
+  postPatch = ''
+    # collective.checkdocs is unmaintained for over 10 years
+    substituteInPlace pyproject.toml \
+      --replace-fail '"collective.checkdocs",' ""
+  '';
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
     click
     jsonschema
     requests
@@ -43,6 +54,7 @@ buildPythonPackage rec {
   meta = with lib; {
     description = "Library and a command line interface for the CVE Services API";
     homepage = "https://github.com/RedHatProductSecurity/cvelib";
+    changelog = "https://github.com/RedHatProductSecurity/cvelib/blob/${version}/CHANGELOG.md";
     license = licenses.mit;
     maintainers = with maintainers; [ raboof ];
     mainProgram = "cve";
