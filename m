From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.umap-learn: switch to pypa builder
Date: Mon, 28 Oct 2024 21:35:34 +0000
Message-ID: <351983.patch.a0909d29beb0@nixpkgs.nixlore.dev>
In-Reply-To: <351983@nixpkgs.nixlore.dev>
References: <351983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351983/commits/a0909d29beb089b54ac7e3eec7f8f3ebc2114a4e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/umap-learn/default.nix | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/umap-learn/default.nix b/pkgs/development/python-modules/umap-learn/default.nix
index d78850f1c675..9d91c6d94ffa 100644
--- a/pkgs/development/python-modules/umap-learn/default.nix
+++ b/pkgs/development/python-modules/umap-learn/default.nix
@@ -5,6 +5,7 @@
   colorcet,
   datashader,
   fetchFromGitHub,
+  setuptools,
   holoviews,
   matplotlib,
   numba,
@@ -12,7 +13,6 @@
   pandas,
   pynndescent,
   pytestCheckHook,
-  pythonOlder,
   scikit-image,
   scikit-learn,
   scipy,
@@ -25,9 +25,7 @@
 buildPythonPackage rec {
   pname = "umap-learn";
   version = "0.5.7";
-  format = "setuptools";
-
-  disabled = pythonOlder "3.6";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "lmcinnes";
@@ -36,7 +34,9 @@ buildPythonPackage rec {
     hash = "sha256-hPYmRDSeDa4JWGekUVq3CWf5NthHTpMpyuUQ1yIkVAE=";
   };
 
-  propagatedBuildInputs = [
+  build-system = [ setuptools ];
+
+  dependencies = [
     numba
     numpy
     pynndescent
@@ -91,6 +91,7 @@ buildPythonPackage rec {
   meta = with lib; {
     description = "Uniform Manifold Approximation and Projection";
     homepage = "https://github.com/lmcinnes/umap";
+    changelog = "https://github.com/lmcinnes/umap/releases/tag/release-${version}";
     license = licenses.bsd3;
     maintainers = [ ];
   };
