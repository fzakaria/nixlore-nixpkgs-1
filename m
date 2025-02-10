From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.dalle-mini: fix build
Date: Mon, 10 Feb 2025 18:17:24 +0000
Message-ID: <380962.patch.e4849060bbe7@nixpkgs.nixlore.dev>
In-Reply-To: <380962@nixpkgs.nixlore.dev>
References: <380962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380962/commits/e4849060bbe74728d7189312c78378416d26b6ae
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/dalle-mini/default.nix     | 26 +++++++++++++++----
 1 file changed, 21 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/dalle-mini/default.nix b/pkgs/development/python-modules/dalle-mini/default.nix
index 2ea9b0c2d0c1..9c227162d351 100644
--- a/pkgs/development/python-modules/dalle-mini/default.nix
+++ b/pkgs/development/python-modules/dalle-mini/default.nix
@@ -3,13 +3,17 @@
   buildPythonPackage,
   fetchPypi,
   fetchpatch,
+
+  # dependencies
   einops,
   emoji,
   flax,
   ftfy,
   jax,
   jaxlib,
+  orbax-checkpoint,
   pillow,
+  pydantic,
   transformers,
   unidecode,
   wandb,
@@ -18,7 +22,7 @@
 buildPythonPackage rec {
   pname = "dalle-mini";
   version = "0.1.5";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
@@ -34,14 +38,26 @@ buildPythonPackage rec {
     })
   ];
 
-  propagatedBuildInputs = [
+  pythonRelaxDeps = [
+    "transformers"
+    "jax"
+    "flax"
+  ];
+
+  pythonRemoveDeps = [
+    "orbax"
+  ];
+
+  dependencies = [
     einops
     emoji
     flax
     ftfy
     jax
     jaxlib
+    orbax-checkpoint
     pillow
+    pydantic
     transformers
     unidecode
     wandb
@@ -51,10 +67,10 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "dalle_mini" ];
 
-  meta = with lib; {
+  meta = {
     description = "Generate images from a text prompt";
     homepage = "https://github.com/borisdayma/dalle-mini";
-    license = licenses.asl20;
-    maintainers = with maintainers; [ r-burns ];
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ r-burns ];
   };
 }
