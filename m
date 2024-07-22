From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python312Packages.spglib: 2.4.0 -> 2.5.0
Date: Mon, 22 Jul 2024 01:35:02 +0000
Message-ID: <329040.patch.ffdf12ece06b@nixpkgs.nixlore.dev>
In-Reply-To: <329040@nixpkgs.nixlore.dev>
References: <329040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329040/commits/ffdf12ece06b8707c5aac6c6ecc32fe9d42d50f2
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/spglib/spglib/raw/v2.5.0/ChangeLog
---
 pkgs/development/python-modules/spglib/default.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/spglib/default.nix b/pkgs/development/python-modules/spglib/default.nix
index 300402b93107..bebf413b2b58 100644
--- a/pkgs/development/python-modules/spglib/default.nix
+++ b/pkgs/development/python-modules/spglib/default.nix
@@ -21,12 +21,12 @@
 
 buildPythonPackage rec {
   pname = "spglib";
-  version = "2.4.0";
+  version = "2.5.0";
   format = "pyproject";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-bmP57mG3DxU6ItO1ULGD2lMfiQR1kX/OIDutRZeqwkM=";
+    hash = "sha256-+LtjiJe+kbnb1MCF2f3h9pBI9ZSeIPODLLlDjldBjUs=";
   };
 
   nativeBuildInputs = [
@@ -40,6 +40,12 @@ buildPythonPackage rec {
 
   dontUseCmakeConfigure = true;
 
+  postPatch = ''
+    # relax v2 constrain in [build-system] intended for binary backward compat
+    substituteInPlace pyproject.toml \
+      --replace-fail "numpy~=2.0" "numpy"
+  '';
+
   propagatedBuildInputs = [ numpy ];
 
   nativeCheckInputs = [
