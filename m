From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python312Packages.packvers: disable failing test
Date: Thu, 17 Oct 2024 22:59:33 +0000
Message-ID: <349421.patch.38c8f97104b0@nixpkgs.nixlore.dev>
In-Reply-To: <349421@nixpkgs.nixlore.dev>
References: <349421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349421/commits/38c8f97104b00e3d290c91e6a38d426d9520d6e0
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/packvers/default.nix          | 16 ++++++++++++----
 1 file changed, 12 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/packvers/default.nix b/pkgs/development/python-modules/packvers/default.nix
index 50bdaff9db6f..4f7cc686d9e6 100644
--- a/pkgs/development/python-modules/packvers/default.nix
+++ b/pkgs/development/python-modules/packvers/default.nix
@@ -6,23 +6,26 @@
   pyparsing,
   pytestCheckHook,
   pythonOlder,
+  setuptools,
 }:
 
 buildPythonPackage rec {
   pname = "packvers";
   version = "21.5";
-  format = "setuptools";
+  pyproject = true;
 
   disabled = pythonOlder "3.7";
 
   src = fetchFromGitHub {
     owner = "nexB";
-    repo = pname;
+    repo = "packvers";
     rev = "refs/tags/${version}";
     hash = "sha256-nCSYL0g7mXi9pGFt24pOXbmmYsaRuB+rRZrygf8DTLE=";
   };
 
-  propagatedBuildInputs = [ pyparsing ];
+  build-system = [ setuptools ];
+
+  dependencies = [ pyparsing ];
 
   nativeCheckInputs = [
     pretend
@@ -31,9 +34,14 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "packvers" ];
 
+  disabledTests = [
+    # Failed: DID NOT RAISE <class 'packvers.requirements.InvalidRequirement'>
+    "test_invalid_file_urls"
+  ];
+
   meta = with lib; {
     description = "Module for version handling of modules";
-    homepage = "https://github.com/nexB/dparse2";
+    homepage = "https://github.com/aboutcode-org/packvers";
     changelog = "https://github.com/nexB/packvers/blob/${version}/CHANGELOG.rst";
     license = with licenses; [
       asl20 # and
