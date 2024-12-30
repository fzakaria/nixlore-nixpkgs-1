From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/25] python312Packages.zope-interface: 6.4.post2 -> 7.2
Date: Mon, 30 Dec 2024 09:22:43 +0000
Message-ID: <369331.patch.dbedf7e8fe6a@nixpkgs.nixlore.dev>
In-Reply-To: <369331@nixpkgs.nixlore.dev>
References: <369331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369331/commits/dbedf7e8fe6af735abb2d7d0eddefb170fbb0c4c
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/zopefoundation/zope.interface/blob/7.2/CHANGES.rst
---
 .../python-modules/zope-interface/default.nix | 28 ++++++++++++-------
 1 file changed, 18 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/zope-interface/default.nix b/pkgs/development/python-modules/zope-interface/default.nix
index 830e4291ef4f..3c5f5b0c478f 100644
--- a/pkgs/development/python-modules/zope-interface/default.nix
+++ b/pkgs/development/python-modules/zope-interface/default.nix
@@ -1,32 +1,40 @@
 {
   lib,
   buildPythonPackage,
-  fetchPypi,
+  fetchFromGitHub,
   setuptools,
-  zope-event,
 }:
 
 buildPythonPackage rec {
-  pname = "zope.interface";
-  version = "6.4.post2";
+  pname = "zope-interface";
+  version = "7.2";
   pyproject = true;
 
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-HCB+b239V0mib1pf2WZgLWuCTsANLfhKfpqSTokzZU4=";
+  src = fetchFromGitHub {
+    owner = "zopefoundation";
+    repo = "zope.interface";
+    tag = version;
+    hash = "sha256-WrS/YHkEmV1G/Scg0xpyu2uFVWTWnEpajqNDvGioVgc=";
   };
 
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail "setuptools < 74" "setuptools"
+  '';
+
   build-system = [ setuptools ];
 
-  dependencies = [ zope-event ];
+  pythonImportsCheck = [ "zope.interface" ];
 
   doCheck = false; # Circular deps.
 
-  meta = with lib; {
+  pythonNamespaces = [ "zope" ];
+
+  meta = {
     changelog = "https://github.com/zopefoundation/zope.interface/blob/${version}/CHANGES.rst";
     description = "Zope.Interface";
     homepage = "https://github.com/zopefoundation/zope.interface";
-    license = licenses.zpl20;
+    license = lib.licenses.zpl21;
     maintainers = [ ];
   };
 }
