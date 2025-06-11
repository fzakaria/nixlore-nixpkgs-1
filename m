From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/53] python3Packages.lektricowifi: 0.0.43 -> 0.1
Date: Wed, 11 Jun 2025 19:39:20 +0000
Message-ID: <415930.patch.fb43cbdb6db3@nixpkgs.nixlore.dev>
In-Reply-To: <415930@nixpkgs.nixlore.dev>
References: <415930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415930/commits/fb43cbdb6db3e0dd5363b804a8c42dba57dcc30a
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/lektricowifi/default.nix | 9 ++-------
 1 file changed, 2 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/lektricowifi/default.nix b/pkgs/development/python-modules/lektricowifi/default.nix
index 39e2f0d62c47..b50b1e63ed33 100644
--- a/pkgs/development/python-modules/lektricowifi/default.nix
+++ b/pkgs/development/python-modules/lektricowifi/default.nix
@@ -12,21 +12,16 @@
 
 buildPythonPackage rec {
   pname = "lektricowifi";
-  version = "0.0.43";
+  version = "0.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Lektrico";
     repo = "lektricowifi";
     tag = "v.${version}";
-    hash = "sha256-NwM1WpH6tS0iAVpG2gSFJpDPPn9nECHAzpOnWzeYPH4=";
+    hash = "sha256-GkRZ+fBjLtiZ3dPsn/xeJ7c0cVMY6SHIs+wqhmXXOTk=";
   };
 
-  postPatch = ''
-    substituteInPlace tests/test_mocked_devices.py \
-      --replace-fail "from asyncmock import AsyncMock" "from unittest.mock import AsyncMock"
-  '';
-
   build-system = [ setuptools ];
 
   pythonRelaxDeps = [
