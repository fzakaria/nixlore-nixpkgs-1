From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.devtools: refactor
Date: Sat, 03 May 2025 23:34:30 +0000
Message-ID: <404022.patch.7a0ab8563b3e@nixpkgs.nixlore.dev>
In-Reply-To: <404022@nixpkgs.nixlore.dev>
References: <404022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404022/commits/7a0ab8563b3e268eb1bae04de6fb387f3f3ae41a
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/devtools/default.nix | 11 ++++-------
 1 file changed, 4 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/devtools/default.nix b/pkgs/development/python-modules/devtools/default.nix
index c29b405339b4..a2d4e5b9aa08 100644
--- a/pkgs/development/python-modules/devtools/default.nix
+++ b/pkgs/development/python-modules/devtools/default.nix
@@ -8,15 +8,12 @@
   pygments,
   pytest-mock,
   pytestCheckHook,
-  pythonOlder,
 }:
 
 buildPythonPackage rec {
   pname = "devtools";
   version = "0.12.2";
-  format = "pyproject";
-
-  disabled = pythonOlder "3.7";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "samuelcolvin";
@@ -35,9 +32,9 @@ buildPythonPackage rec {
       --replace-fail 'asttokens>=2.0.0,<3.0.0' 'asttokens>=2.0.0' \
   '';
 
-  nativeBuildInputs = [ hatchling ];
+  build-system = [ hatchling ];
 
-  propagatedBuildInputs = [
+  dependencies = [
     asttokens
     executing
     pygments
@@ -68,7 +65,7 @@ buildPythonPackage rec {
   meta = with lib; {
     description = "Python's missing debug print command and other development tools";
     homepage = "https://python-devtools.helpmanual.io/";
-    changelog = "https://github.com/samuelcolvin/python-devtools/releases/tag/v${version}";
+    changelog = "https://github.com/samuelcolvin/python-devtools/releases/tag/${src.tag}";
     license = licenses.mit;
     maintainers = with maintainers; [ jdahm ];
   };
