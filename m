From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.mailsuite: 1.9.18 -> 1.9.20
Date: Sun, 23 Mar 2025 13:34:30 +0000
Message-ID: <392381.patch.ab5e33b54f26@nixpkgs.nixlore.dev>
In-Reply-To: <392381@nixpkgs.nixlore.dev>
References: <392381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392381/commits/ab5e33b54f264cae428afbf79eec41ca920ed7b4
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/seanthegeek/mailsuite/blob/master/CHANGELOG.md
---
 .../python-modules/mailsuite/default.nix      | 32 +++++++++----------
 1 file changed, 15 insertions(+), 17 deletions(-)

diff --git a/pkgs/development/python-modules/mailsuite/default.nix b/pkgs/development/python-modules/mailsuite/default.nix
index a58dfba8dbea..52700d5c168a 100644
--- a/pkgs/development/python-modules/mailsuite/default.nix
+++ b/pkgs/development/python-modules/mailsuite/default.nix
@@ -1,38 +1,34 @@
 {
-  buildPythonPackage,
-  fetchPypi,
-  pythonOlder,
   lib,
-
-  # pythonPackages
-  hatchling,
+  buildPythonPackage,
   dnspython,
   expiringdict,
+  fetchPypi,
+  hatchling,
   html2text,
-  mail-parser,
   imapclient,
+  mail-parser,
   publicsuffix2,
+  pythonOlder,
 }:
 
 buildPythonPackage rec {
   pname = "mailsuite";
-  version = "1.9.18";
-  format = "pyproject";
+  version = "1.9.20";
+  pyproject = true;
 
-  disabled = pythonOlder "3.6";
+  disabled = pythonOlder "3.8";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-3rK5PgcAOKVvZbFT7PaZX9lhU8yKpPQozvh2F8mTkfA=";
+    hash = "sha256-1DS0TzEejvviF3BPBiiCVJLOOi8RQuGoDIpKRm+CNHo=";
   };
 
-  nativeBuildInputs = [ hatchling ];
+  pythonRelaxDeps = [ "mail-parser" ];
 
-  pythonRelaxDeps = [
-    "mail-parser"
-  ];
+  build-system = [ hatchling ];
 
-  propagatedBuildInputs = [
+  dependencies = [
     dnspython
     expiringdict
     html2text
@@ -43,12 +39,14 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "mailsuite" ];
 
+  # Module has no tests
   doCheck = false;
 
   meta = {
     description = "Python package to simplify receiving, parsing, and sending email";
     homepage = "https://seanthegeek.github.io/mailsuite/";
-    maintainers = with lib.maintainers; [ talyz ];
+    changelog = "https://github.com/seanthegeek/mailsuite/blob/master/CHANGELOG.md";
     license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ talyz ];
   };
 }
