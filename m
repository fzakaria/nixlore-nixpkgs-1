From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.exceptiongroup: refactor
Date: Wed, 22 May 2024 22:39:24 +0000
Message-ID: <313819.patch.31a6e1387f69@nixpkgs.nixlore.dev>
In-Reply-To: <313819@nixpkgs.nixlore.dev>
References: <313819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313819/commits/31a6e1387f69eaaf01638764cd2fa3903d2d621d
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/exceptiongroup/default.nix          | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/exceptiongroup/default.nix b/pkgs/development/python-modules/exceptiongroup/default.nix
index 7dc9c78852ea..c39354ac24cc 100644
--- a/pkgs/development/python-modules/exceptiongroup/default.nix
+++ b/pkgs/development/python-modules/exceptiongroup/default.nix
@@ -4,30 +4,30 @@
   fetchFromGitHub,
   flit-scm,
   pytestCheckHook,
-  pythonOlder,
   pythonAtLeast,
+  pythonOlder,
 }:
 
 buildPythonPackage rec {
   pname = "exceptiongroup";
   version = "1.2.1";
-  format = "pyproject";
+  pyproject = true;
 
   disabled = pythonOlder "3.7";
 
   src = fetchFromGitHub {
     owner = "agronholm";
     repo = "exceptiongroup";
-    rev = version;
+    rev = "refs/tags/${version}";
     hash = "sha256-87HmZsbsoV7QPHux50sYsFY2RaIc3627dH3WAwqXfQU=";
   };
 
   nativeBuildInputs = [ flit-scm ];
 
-  doCheck = pythonAtLeast "3.11"; # infinite recursion with pytest
-
   nativeCheckInputs = [ pytestCheckHook ];
 
+  doCheck = pythonAtLeast "3.11"; # infinite recursion with pytest
+
   pythonImportsCheck = [ "exceptiongroup" ];
 
   meta = with lib; {
