From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] example-robot-data: submodule is no longer required
Date: Wed, 02 Apr 2025 12:12:25 +0000
Message-ID: <395461.patch.235415cacf3c@nixpkgs.nixlore.dev>
In-Reply-To: <395461@nixpkgs.nixlore.dev>
References: <395461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395461/commits/235415cacf3c3caa75ee902ea0e738a827854372
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ref. https://github.com/Gepetto/example-robot-data/pull/277
---
 pkgs/by-name/ex/example-robot-data/package.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ex/example-robot-data/package.nix b/pkgs/by-name/ex/example-robot-data/package.nix
index 35483310bff3..c7523509fa62 100644
--- a/pkgs/by-name/ex/example-robot-data/package.nix
+++ b/pkgs/by-name/ex/example-robot-data/package.nix
@@ -3,6 +3,7 @@
   doxygen,
   fetchFromGitHub,
   lib,
+  jrl-cmakemodules,
   pkg-config,
   pythonSupport ? false,
   python3Packages,
@@ -17,8 +18,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "Gepetto";
     repo = "example-robot-data";
     rev = "v${finalAttrs.version}";
-    fetchSubmodules = true;
-    hash = "sha256-702+hR8YzxfHBZYF2Q//4gRF/cx4kdQ1oNHtnYL5xp0=";
+    hash = "sha256-i5YU5lcbB3gm8/YrRRiE2NDcLEq7+eF7GtIrJ1DF1cU=";
   };
 
   outputs = [
@@ -39,7 +39,9 @@ stdenv.mkDerivation (finalAttrs: {
       python3Packages.pythonImportsCheckHook
     ];
 
-  propagatedBuildInputs = lib.optionals pythonSupport [ python3Packages.pinocchio ];
+  propagatedBuildInputs = [
+    jrl-cmakemodules
+  ] ++ lib.optionals pythonSupport [ python3Packages.pinocchio ];
 
   cmakeFlags = [ (lib.cmakeBool "BUILD_PYTHON_INTERFACE" pythonSupport) ];
 
