From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/36] pinocchio: use pythonImportsCheckHook
Date: Wed, 18 Sep 2024 08:12:02 +0000
Message-ID: <342751.patch.4b7ee3013e56@nixpkgs.nixlore.dev>
In-Reply-To: <342751@nixpkgs.nixlore.dev>
References: <342751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342751/commits/4b7ee3013e569488a9b587b9dde7f437e301fcd3
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/pinocchio/default.nix | 8 ++------
 1 file changed, 2 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/libraries/pinocchio/default.nix b/pkgs/development/libraries/pinocchio/default.nix
index 33fb913ca9e9..238ae8d46337 100644
--- a/pkgs/development/libraries/pinocchio/default.nix
+++ b/pkgs/development/libraries/pinocchio/default.nix
@@ -59,6 +59,7 @@ stdenv.mkDerivation (finalAttrs: {
     cmake
   ] ++ lib.optionals pythonSupport [
     python3Packages.python
+    python3Packages.pythonImportsCheckHook
   ];
 
   propagatedBuildInputs = [
@@ -91,12 +92,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   doCheck = true;
-
-  # pythonImportsCheck, but in stdenv.mkDerivation
-  postInstall = lib.optionalString pythonSupport ''
-    PYTHONPATH=$out/${python3Packages.python.sitePackages}:$PYTHONPATH
-    python -c "import pinocchio"
-  '';
+  pythonImportsCheck = [ "pinocchio" ];
 
   meta = {
     description = "Fast and flexible implementation of Rigid Body Dynamics algorithms and their analytical derivatives";
