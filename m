From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/13] python312Packages.python-smarttub: modernize
Date: Fri, 15 Nov 2024 20:17:29 +0000
Message-ID: <356272.patch.7ca2b22e0304@nixpkgs.nixlore.dev>
In-Reply-To: <356272@nixpkgs.nixlore.dev>
References: <356272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356272/commits/7ca2b22e0304ac97b4f17a4ad096d71ac268ae3a
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/python-smarttub/default.nix    | 15 +++++++--------
 1 file changed, 7 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/python-smarttub/default.nix b/pkgs/development/python-modules/python-smarttub/default.nix
index 877cba843a93..a79b3d75b38b 100644
--- a/pkgs/development/python-modules/python-smarttub/default.nix
+++ b/pkgs/development/python-modules/python-smarttub/default.nix
@@ -10,23 +10,26 @@
   pytestCheckHook,
   python-dateutil,
   pythonOlder,
+  setuptools,
 }:
 
 buildPythonPackage rec {
   pname = "python-smarttub";
   version = "0.0.38";
-  format = "setuptools";
+  pyproject = true;
 
   disabled = pythonOlder "3.8";
 
   src = fetchFromGitHub {
     owner = "mdz";
-    repo = pname;
+    repo = "python-smarttub";
     rev = "refs/tags/v${version}";
     hash = "sha256-ErGBOO5aes4Avmt2M6rkZPmjwsCMZdNnLhMDYhlULzU=";
   };
 
-  propagatedBuildInputs = [
+  build-system = [ setuptools ];
+
+  dependencies = [
     aiohttp
     inflection
     pyjwt
@@ -39,14 +42,10 @@ buildPythonPackage rec {
     pytestCheckHook
   ];
 
-  postPatch = ''
-    substituteInPlace setup.py \
-      --replace "pyjwt~=2.1.0" "pyjwt>=2.1.0"
-  '';
-
   pythonImportsCheck = [ "smarttub" ];
 
   meta = with lib; {
+    changelog = "https://github.com/mdz/python-smarttub/releases/tag/v${version}";
     description = "Python API for SmartTub enabled hot tubs";
     homepage = "https://github.com/mdz/python-smarttub";
     license = with licenses; [ mit ];
