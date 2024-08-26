From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] hpp-fcl: avoid use of meta = with lib;
Date: Mon, 26 Aug 2024 20:27:46 +0000
Message-ID: <337549.patch.90a6f86d47ed@nixpkgs.nixlore.dev>
In-Reply-To: <337549@nixpkgs.nixlore.dev>
References: <337549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337549/commits/90a6f86d47ed76ef4501bed8a9835c6ccbfb6f50
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hp/hpp-fcl/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/hp/hpp-fcl/package.nix b/pkgs/by-name/hp/hpp-fcl/package.nix
index 3b260503260e..78ce6456c301 100644
--- a/pkgs/by-name/hp/hpp-fcl/package.nix
+++ b/pkgs/by-name/hp/hpp-fcl/package.nix
@@ -72,10 +72,10 @@ stdenv.mkDerivation (finalAttrs: {
     moveToOutput share/${finalAttrs.pname} "$dev"
   '';
 
-  meta = with lib; {
+  meta = {
     description = "Extension of the Flexible Collision Library";
     homepage = "https://github.com/humanoid-path-planner/hpp-fcl";
-    license = licenses.bsd3;
-    maintainers = with maintainers; [ nim65s ];
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ nim65s ];
   };
 })
