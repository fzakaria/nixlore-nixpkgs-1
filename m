From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/25] python312Packages.zope-proxy: 5.3 -> 6.1
Date: Mon, 30 Dec 2024 09:22:48 +0000
Message-ID: <369331.patch.09aee6801235@nixpkgs.nixlore.dev>
In-Reply-To: <369331@nixpkgs.nixlore.dev>
References: <369331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369331/commits/09aee68012350575e577a84655bd274d158328f1
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/zopefoundation/zope.proxy/blob/6.1/CHANGES.rst
---
 .../python-modules/zope-proxy/default.nix     | 31 +++++++++++--------
 1 file changed, 18 insertions(+), 13 deletions(-)

diff --git a/pkgs/development/python-modules/zope-proxy/default.nix b/pkgs/development/python-modules/zope-proxy/default.nix
index cb204cc57753..b480cdd9396e 100644
--- a/pkgs/development/python-modules/zope-proxy/default.nix
+++ b/pkgs/development/python-modules/zope-proxy/default.nix
@@ -1,39 +1,44 @@
 {
   lib,
   buildPythonPackage,
-  fetchPypi,
-  pythonOlder,
+  fetchFromGitHub,
   setuptools,
   zope-interface,
 }:
 
 buildPythonPackage rec {
   pname = "zope-proxy";
-  version = "5.3";
+  version = "6.1";
   pyproject = true;
 
-  disabled = pythonOlder "3.7";
-
-  src = fetchPypi {
-    pname = "zope.proxy";
-    inherit version;
-    hash = "sha256-rSTSjrxq3p++vgzEvcTsUNHe5BpFPjMa/SoSYL6Wdgg=";
+  src = fetchFromGitHub {
+    owner = "zopefoundation";
+    repo = "zope.proxy";
+    tag = version;
+    hash = "sha256-RgkUojCAfwAGv8Jek2Ucg0KMtPviwXjuiO70iisParM=";
   };
 
-  nativeBuildInputs = [ setuptools ];
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail "setuptools<74" "setuptools"
+  '';
+
+  build-system = [ setuptools ];
 
-  propagatedBuildInputs = [ zope-interface ];
+  dependencies = [ zope-interface ];
 
   # circular deps
   doCheck = false;
 
   pythonImportsCheck = [ "zope.proxy" ];
 
-  meta = with lib; {
+  pythonNamespaces = [ "zope" ];
+
+  meta = {
     homepage = "https://github.com/zopefoundation/zope.proxy";
     description = "Generic Transparent Proxies";
     changelog = "https://github.com/zopefoundation/zope.proxy/blob/${version}/CHANGES.rst";
-    license = licenses.zpl21;
+    license = lib.licenses.zpl21;
     maintainers = [ ];
   };
 }
