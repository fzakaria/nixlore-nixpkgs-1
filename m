From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 023/100] python312Packages.python-axolotl-curve25519: refactor
Date: Thu, 03 Oct 2024 01:20:57 +0000
Message-ID: <346040.patch.a5d305997553@nixpkgs.nixlore.dev>
In-Reply-To: <346040@nixpkgs.nixlore.dev>
References: <346040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346040/commits/a5d305997553b773d555938332cea8823f1bbde5
X-GitHub-Login: vandrw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-axolotl-curve25519/default.nix             | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/python-axolotl-curve25519/default.nix b/pkgs/development/python-modules/python-axolotl-curve25519/default.nix
index c7fa9eb4c845..6dfdab632d04 100644
--- a/pkgs/development/python-modules/python-axolotl-curve25519/default.nix
+++ b/pkgs/development/python-modules/python-axolotl-curve25519/default.nix
@@ -3,12 +3,13 @@
   buildPythonPackage,
   fetchPypi,
   fetchpatch,
+  setuptools,
 }:
 
 buildPythonPackage rec {
   pname = "python-axolotl-curve25519";
   version = "0.4.1.post2";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
@@ -23,10 +24,12 @@ buildPythonPackage rec {
     })
   ];
 
-  meta = with lib; {
+  build-system = [ setuptools ];
+
+  meta = {
     homepage = "https://github.com/tgalal/python-axolotl-curve25519";
     description = "Curve25519 with ed25519 signatures";
-    maintainers = with maintainers; [ abbradar ];
-    license = licenses.gpl3;
+    maintainers = with lib.maintainers; [ abbradar ];
+    license = lib.licenses.gpl3;
   };
 }
