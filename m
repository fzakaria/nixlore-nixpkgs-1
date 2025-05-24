From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.requirements-parser: 0.11.0 -> 0.13.0
Date: Sat, 24 May 2025 11:06:14 +0000
Message-ID: <410485.patch.ca8260a9b5c2@nixpkgs.nixlore.dev>
In-Reply-To: <410485@nixpkgs.nixlore.dev>
References: <410485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410485/commits/ca8260a9b5c2aa20ffcde76f796c33295ac6d0ef
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/requirements-parser/default.nix | 14 ++++++--------
 1 file changed, 6 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/requirements-parser/default.nix b/pkgs/development/python-modules/requirements-parser/default.nix
index c58ff3f0f085..6586c83cbae7 100644
--- a/pkgs/development/python-modules/requirements-parser/default.nix
+++ b/pkgs/development/python-modules/requirements-parser/default.nix
@@ -5,29 +5,27 @@
   poetry-core,
   pytestCheckHook,
   pythonOlder,
-  setuptools,
-  types-setuptools,
+  packaging,
 }:
 
 buildPythonPackage rec {
   pname = "requirements-parser";
-  version = "0.11.0";
+  version = "0.13.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.7";
+  disabled = pythonOlder "3.8";
 
   src = fetchFromGitHub {
     owner = "madpah";
     repo = "requirements-parser";
     tag = "v${version}";
-    hash = "sha256-o9IriQXa2Pd7s16IENqcWgi73XZQoXsbXU471V1CFaI=";
+    hash = "sha256-AwsLcHjPfP+cYpKCQVgIcyzUhnqeIBJ92QLR48E6EtI=";
   };
 
   build-system = [ poetry-core ];
 
   dependencies = [
-    setuptools
-    types-setuptools
+    packaging
   ];
 
   nativeCheckInputs = [ pytestCheckHook ];
@@ -37,7 +35,7 @@ buildPythonPackage rec {
   meta = with lib; {
     description = "Pip requirements file parser";
     homepage = "https://github.com/davidfischer/requirements-parser";
-    changelog = "https://github.com/madpah/requirements-parser/blob/v${version}/CHANGELOG.md";
+    changelog = "https://github.com/madpah/requirements-parser/blob/${src.tag}/CHANGELOG.md";
     license = licenses.bsd2;
     maintainers = [ ];
   };
