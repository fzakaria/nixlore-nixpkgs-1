From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python312Packages.pyftdi: refactor
Date: Thu, 11 Apr 2024 21:47:07 +0000
Message-ID: <303468.patch.71c63c8ca82a@nixpkgs.nixlore.dev>
In-Reply-To: <303468@nixpkgs.nixlore.dev>
References: <303468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303468/commits/71c63c8ca82a04b1b1c0847aa471fb9d7bf1ae6f
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyftdi/default.nix | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/pyftdi/default.nix b/pkgs/development/python-modules/pyftdi/default.nix
index 718d17bcb49c..4cba27f92068 100644
--- a/pkgs/development/python-modules/pyftdi/default.nix
+++ b/pkgs/development/python-modules/pyftdi/default.nix
@@ -4,23 +4,28 @@
 , pyserial
 , pythonOlder
 , pyusb
+, setuptools
 }:
 
 buildPythonPackage rec {
   pname = "pyftdi";
   version = "0.55.4";
-  format = "setuptools";
+  pyproject = true;
 
   disabled = pythonOlder "3.7";
 
   src = fetchFromGitHub {
     owner = "eblot";
-    repo = pname;
-    rev = "v${version}";
+    repo = "pyftdi";
+    rev = "refs/tags/v${version}";
     hash = "sha256-InJJnbAPYlV071EkEWECJC79HLZ6SWo2VP7PqMgOGow=";
   };
 
-  propagatedBuildInputs = [
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
     pyserial
     pyusb
   ];
