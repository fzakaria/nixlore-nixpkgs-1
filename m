From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.python-axolotl-curve25519: refactor
Date: Sat, 09 Nov 2024 08:11:51 +0000
Message-ID: <354706.patch.63d9179dd4e9@nixpkgs.nixlore.dev>
In-Reply-To: <354706@nixpkgs.nixlore.dev>
References: <354706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354706/commits/63d9179dd4e935e0c3f508ff8a0c1ef065e25e89
X-GitHub-Login: Moraxyc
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
