From: "Eric Berquist" <eric.berquist@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.numpy-groupies: refactor
Date: Sat, 17 Aug 2024 19:49:33 +0000
Message-ID: <335449.patch.d801ea089d4a@nixpkgs.nixlore.dev>
In-Reply-To: <335449@nixpkgs.nixlore.dev>
References: <335449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335449/commits/d801ea089d4a4467c2593069e3ccdce26edc3d1c
X-GitHub-Login: berquist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- remove meta with lib (https://github.com/NixOS/nixpkgs/issues/208242)
- use with lib.maintainers (https://github.com/NixOS/nixpkgs/issues/331085)
---
 pkgs/development/python-modules/numpy-groupies/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/numpy-groupies/default.nix b/pkgs/development/python-modules/numpy-groupies/default.nix
index 73d56a69305b..52feff514904 100644
--- a/pkgs/development/python-modules/numpy-groupies/default.nix
+++ b/pkgs/development/python-modules/numpy-groupies/default.nix
@@ -37,11 +37,11 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "numpy_groupies" ];
 
-  meta = with lib; {
+  meta = {
     homepage = "https://github.com/ml31415/numpy-groupies";
     changelog = "https://github.com/ml31415/numpy-groupies/releases/tag/v${version}";
     description = "Optimised tools for group-indexing operations: aggregated sum and more";
-    license = licenses.bsd2;
-    maintainers = [ maintainers.berquist ];
+    license = lib.licenses.bsd2;
+    maintainers = with lib.maintainers; [ berquist ];
   };
 }
