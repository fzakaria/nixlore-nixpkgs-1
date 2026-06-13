From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.zstd: modernize
Date: Sat, 13 Jun 2026 19:20:04 +0000
Message-ID: <531451.patch.ff219f349877@nixpkgs.nixlore.dev>
In-Reply-To: <531451@nixpkgs.nixlore.dev>
References: <531451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531451/commits/ff219f3498779e5b7f358b4e87385034334785fd
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/zstd/default.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/zstd/default.nix b/pkgs/development/python-modules/zstd/default.nix
index b88d845155ba..2b0eec9c5de2 100644
--- a/pkgs/development/python-modules/zstd/default.nix
+++ b/pkgs/development/python-modules/zstd/default.nix
@@ -9,13 +9,13 @@
   pytest,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "zstd";
   version = "1.5.7.3";
   pyproject = true;
 
   src = fetchPypi {
-    inherit pname version;
+    inherit (finalAttrs) pname version;
     hash = "sha256-QD5SBfSsBLkuawzaZUvi9R3iaCKKDbAGe8CH+qzy9JU=";
   };
 
@@ -40,7 +40,7 @@ buildPythonPackage rec {
     # Running tests via setup.py triggers an attempt to recompile with the vendored zstd
     ZSTD_EXTERNAL = 1;
     VERSION = zstd.version;
-    PKG_VERSION = version;
+    PKG_VERSION = finalAttrs.version;
   };
 
   nativeCheckInputs = [ pytest ];
@@ -48,10 +48,12 @@ buildPythonPackage rec {
     pytest
   '';
 
+  pythonImportsCheck = [ "zstd" ];
+
   meta = {
     description = "Simple python bindings to Yann Collet ZSTD compression library";
     homepage = "https://github.com/sergey-dryabzhinsky/python-zstd";
     license = lib.licenses.bsd2;
     maintainers = with lib.maintainers; [ eadwu ];
   };
-}
+})
