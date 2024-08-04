From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.ptpython: refactor
Date: Sun, 04 Aug 2024 00:02:51 +0000
Message-ID: <332107.patch.b8fafeb09c18@nixpkgs.nixlore.dev>
In-Reply-To: <332107@nixpkgs.nixlore.dev>
References: <332107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332107/commits/b8fafeb09c18432cde8cdb1ef00a23d145a3418f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ptpython/default.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/ptpython/default.nix b/pkgs/development/python-modules/ptpython/default.nix
index 6a86227c50c0..3ec9a6f76d76 100644
--- a/pkgs/development/python-modules/ptpython/default.nix
+++ b/pkgs/development/python-modules/ptpython/default.nix
@@ -4,16 +4,16 @@
   pythonOlder,
   fetchPypi,
   appdirs,
-  importlib-metadata,
   jedi,
   prompt-toolkit,
   pygments,
+  setuptools,
 }:
 
 buildPythonPackage rec {
   pname = "ptpython";
   version = "3.0.29";
-  format = "setuptools";
+  pyproject = true;
 
   disabled = pythonOlder "3.7";
 
@@ -22,12 +22,14 @@ buildPythonPackage rec {
     hash = "sha256-udYlGDrvk6Zz/DLL4cH8r1FBLnpPGVkFIc2syt8lGG4=";
   };
 
-  propagatedBuildInputs = [
+  build-system = [ setuptools ];
+
+  dependencies = [
     appdirs
     jedi
     prompt-toolkit
     pygments
-  ] ++ lib.optionals (pythonOlder "3.8") [ importlib-metadata ];
+  ];
 
   # no tests to run
   doCheck = false;
