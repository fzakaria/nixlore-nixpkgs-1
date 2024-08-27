From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python312Packages.multiset: refactor
Date: Tue, 27 Aug 2024 14:23:57 +0000
Message-ID: <337723.patch.56864b3bb6b0@nixpkgs.nixlore.dev>
In-Reply-To: <337723@nixpkgs.nixlore.dev>
References: <337723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337723/commits/56864b3bb6b01e52cbe797908e6916e9fd93aeaf
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/multiset/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/multiset/default.nix b/pkgs/development/python-modules/multiset/default.nix
index f6b07edbdf82..ea8ee3f03f72 100644
--- a/pkgs/development/python-modules/multiset/default.nix
+++ b/pkgs/development/python-modules/multiset/default.nix
@@ -10,7 +10,7 @@
 buildPythonPackage rec {
   pname = "multiset";
   version = "3.2.0";
-  format = "pyproject";
+  pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
@@ -22,15 +22,15 @@ buildPythonPackage rec {
     sed -i '/python_requires/d' setup.cfg
   '';
 
-  nativeBuildInputs = [
+  build-system = [
     setuptools
     setuptools-scm
   ];
 
-  pythonImportsCheck = [ "multiset" ];
-
   nativeCheckInputs = [ pytestCheckHook ];
 
+  pythonImportsCheck = [ "multiset" ];
+
   meta = with lib; {
     description = "Implementation of a multiset";
     homepage = "https://github.com/wheerd/multiset";
