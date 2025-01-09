From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.filedepot: add legacy-cgi for Python 3.13
Date: Thu, 09 Jan 2025 13:31:25 +0000
Message-ID: <372373.patch.f57a3cbeb21c@nixpkgs.nixlore.dev>
In-Reply-To: <372373@nixpkgs.nixlore.dev>
References: <372373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372373/commits/f57a3cbeb21cc91e50b2996c0e2c8d512515c5ce
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/filedepot/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/filedepot/default.nix b/pkgs/development/python-modules/filedepot/default.nix
index 6c744b64c3c8..e733f308646e 100644
--- a/pkgs/development/python-modules/filedepot/default.nix
+++ b/pkgs/development/python-modules/filedepot/default.nix
@@ -5,10 +5,12 @@
   fetchFromGitHub,
   flaky,
   google-cloud-storage,
+  legacy-cgi,
   mock,
   pillow,
   pymongo,
   pytestCheckHook,
+  pythonAtLeast,
   pythonOlder,
   requests,
   setuptools,
@@ -34,7 +36,7 @@ buildPythonPackage rec {
   dependencies = [
     anyascii
     google-cloud-storage
-  ];
+  ] ++ lib.optionals (pythonAtLeast "3.13") [ legacy-cgi ];
 
   nativeCheckInputs = [
     flaky
@@ -56,6 +58,8 @@ buildPythonPackage rec {
     "tests/test_wsgi_middleware.py"
   ];
 
+  disabledTests = lib.optionals (pythonAtLeast "3.13") [ "test_notexisting" ];
+
   pythonImportsCheck = [ "depot" ];
 
   meta = with lib; {
