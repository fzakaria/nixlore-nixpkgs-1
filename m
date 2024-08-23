From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.iso4217: refactor
Date: Fri, 23 Aug 2024 06:57:40 +0000
Message-ID: <336706.patch.de1555c8bfd6@nixpkgs.nixlore.dev>
In-Reply-To: <336706@nixpkgs.nixlore.dev>
References: <336706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336706/commits/de1555c8bfd6bc6626711f35eb1414a078357af7
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- update data source
---
 .../python-modules/iso4217/default.nix            | 15 +++++++++------
 1 file changed, 9 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/iso4217/default.nix b/pkgs/development/python-modules/iso4217/default.nix
index ca130c49a304..56945d3ed07a 100644
--- a/pkgs/development/python-modules/iso4217/default.nix
+++ b/pkgs/development/python-modules/iso4217/default.nix
@@ -7,29 +7,32 @@
   pytestCheckHook,
   python,
   pythonOlder,
+  setuptools,
 }:
 let
   table = fetchurl {
     # See https://github.com/dahlia/iso4217/blob/main/setup.py#L19
-    url = "http://www.currency-iso.org/dam/downloads/lists/list_one.xml";
-    hash = "sha256-bp8uTMR1YRaI2cJLo0kdt9xD4nNaWK+LdlheWQ26qy0=";
+    url = "https://www.six-group.com/dam/download/financial-information/data-center/iso-currrency/lists/list-one.xml";
+    hash = "sha256-r1mRvI/qcOYOGKVzXHJGFdYxc+YlzpcdnWJExaF0Mp0=";
   };
 in
 buildPythonPackage rec {
   pname = "iso4217";
   version = "1.12";
-  format = "setuptools";
+  pyproject = true;
 
   disabled = pythonOlder "3.7";
 
   src = fetchFromGitHub {
     owner = "dahlia";
-    repo = pname;
-    rev = version;
+    repo = "iso4217";
+    rev = "refs/tags/${version}";
     hash = "sha256-xOKfdk8Bn9f5oszS0IHUD6HgzL9VSa5GBZ28n4fvAck=";
   };
 
-  propagatedBuildInputs = lib.optionals (pythonOlder "3.9") [ importlib-resources ];
+  build-system = [ setuptools ];
+
+  dependencies = lib.optionals (pythonOlder "3.9") [ importlib-resources ];
 
   nativeCheckInputs = [ pytestCheckHook ];
 
