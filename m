From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python312Packages.rx: enable pyproject
Date: Wed, 21 Aug 2024 02:30:26 +0000
Message-ID: <336219.patch.04db3f04485c@nixpkgs.nixlore.dev>
In-Reply-To: <336219@nixpkgs.nixlore.dev>
References: <336219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336219/commits/04db3f04485c5e99e103bed2116b8cb0f4e66791
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/rx/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/rx/default.nix b/pkgs/development/python-modules/rx/default.nix
index 5eeadcdd6244..3102568bcb82 100644
--- a/pkgs/development/python-modules/rx/default.nix
+++ b/pkgs/development/python-modules/rx/default.nix
@@ -3,12 +3,14 @@
   fetchPypi,
   buildPythonPackage,
   pythonOlder,
+  setuptools,
 }:
 
 buildPythonPackage rec {
   pname = "rx";
   version = "3.2.0";
-  format = "setuptools";
+  pyproject = true;
+
   disabled = pythonOlder "3.6";
 
   # Use fetchPypi to avoid the updater script to migrate it to `reactivex` which
@@ -19,6 +21,8 @@ buildPythonPackage rec {
     sha256 = "b657ca2b45aa485da2f7dcfd09fac2e554f7ac51ff3c2f8f2ff962ecd963d91c";
   };
 
+  build-system = [ setuptools ];
+
   doCheck = false; # PyPI tarball does not provides tests
 
   pythonImportsCheck = [ "rx" ];
