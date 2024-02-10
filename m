From: "ocfox" <i@ocfox.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python311Packages.ilua: fix build
Date: Sat, 10 Feb 2024 16:43:30 +0000
Message-ID: <287817.patch.937686e794f0@nixpkgs.nixlore.dev>
In-Reply-To: <287817@nixpkgs.nixlore.dev>
References: <287817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287817/commits/937686e794f027c238ea2f598e49d65f092c8a08
X-GitHub-Login: ocfox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/ilua/default.nix           | 28 +++++++++++++------
 1 file changed, 19 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/ilua/default.nix b/pkgs/development/python-modules/ilua/default.nix
index 9c6a7f6cb337..e342b662a5cb 100644
--- a/pkgs/development/python-modules/ilua/default.nix
+++ b/pkgs/development/python-modules/ilua/default.nix
@@ -1,6 +1,9 @@
 { lib
 , buildPythonPackage
-, fetchPypi
+, fetchFromGitHub
+, setuptools
+, setuptools-scm
+, wheel
 , jupyter-console
 , jupyter-core
 , pygments
@@ -11,13 +14,22 @@
 buildPythonPackage rec {
   pname = "ilua";
   version = "0.2.1";
-  format = "pyproject";
+  pyproject = true;
 
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-YxV6xC7GS5NXyMPRZN9YIJxamgP2etwrZUAZjk5PjtU=";
+  src = fetchFromGitHub {
+    owner = "guysv";
+    repo = "ilua";
+    rev = "0.2.1+pass.env.explicit.1";
+    hash = "sha256-4RndqiSAVo1yF5zvVZMhIKOlTGRBlP67RsRe9wUfTAQ=";
+    fetchSubmodules = true;
   };
 
+  nativeBuildInputs = [
+    setuptools
+    setuptools-scm
+    wheel
+  ];
+
   propagatedBuildInputs = [
     jupyter-console
     jupyter-core
@@ -26,14 +38,12 @@ buildPythonPackage rec {
     txzmq
   ];
 
-  # No tests found
-  doCheck = false;
-
   pythonImportsCheck = [ "ilua" ];
 
   meta = with lib; {
     description = "Portable Lua kernel for Jupyter";
-    homepage = "https://github.com/guysv/ilua";
+    homepage = "https://github.com/guysv/ilua/";
+    changelog = "https://github.com/guysv/ilua/blob/${src.rev}/CHANGES.md";
     license = licenses.gpl2Only;
     maintainers = with maintainers; [ wolfangaukang ];
   };
