From: "Florian Franzen" <Florian.Franzen@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.leveldb: disable past 3.12
Date: Wed, 18 Sep 2024 08:35:10 +0000
Message-ID: <342756.patch.0e4b6c1c7fae@nixpkgs.nixlore.dev>
In-Reply-To: <342756@nixpkgs.nixlore.dev>
References: <342756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342756/commits/0e4b6c1c7faec2a6bfdc4f85a4c11cfa992e525c
X-GitHub-Login: FlorianFranzen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/leveldb/default.nix | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/leveldb/default.nix b/pkgs/development/python-modules/leveldb/default.nix
index 7212c2c4e02b..a13f11c74206 100644
--- a/pkgs/development/python-modules/leveldb/default.nix
+++ b/pkgs/development/python-modules/leveldb/default.nix
@@ -1,19 +1,26 @@
 {
   lib,
-  fetchPypi,
   buildPythonPackage,
+  fetchPypi,
+  pythonAtLeast,
+  setuptools,
 }:
 
 buildPythonPackage rec {
   pname = "leveldb";
   version = "0.201";
-  format = "setuptools";
+
+  pyproject = true;
+
+  disabled = pythonAtLeast "3.12";
 
   src = fetchPypi {
     inherit pname version;
     sha256 = "1cffe776842917e09f073bd6ea5856c64136aebddbe51bd17ea29913472fecbf";
   };
 
+  nativeBuildInputs = [ setuptools ];
+
   meta = with lib; {
     homepage = "https://code.google.com/archive/p/py-leveldb/";
     description = "Thread-safe Python bindings for LevelDB";
