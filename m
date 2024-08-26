From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] hpp-fcl: fix import check
Date: Mon, 26 Aug 2024 20:27:41 +0000
Message-ID: <337549.patch.d791bfec0508@nixpkgs.nixlore.dev>
In-Reply-To: <337549@nixpkgs.nixlore.dev>
References: <337549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337549/commits/d791bfec05086daae182b284fd61d0d0cd9a2185
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/hpp-fcl/default.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/hpp-fcl/default.nix b/pkgs/development/libraries/hpp-fcl/default.nix
index d5e96966e4d5..31e403207f65 100644
--- a/pkgs/development/libraries/hpp-fcl/default.nix
+++ b/pkgs/development/libraries/hpp-fcl/default.nix
@@ -55,9 +55,11 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   doCheck = true;
-  pythonImportsCheck = lib.optionals (!pythonSupport) [
-    "hppfcl"
-  ];
+  # pythonImportsCheck, but in stdenv.mkDerivation
+  postInstall = lib.optionalString pythonSupport ''
+    PYTHONPATH=$out/${python3Packages.python.sitePackages}:$PYTHONPATH
+    python -c "import hppfcl"
+  '';
 
   outputs = [ "dev" "out" "doc" ];
   postFixup = ''
