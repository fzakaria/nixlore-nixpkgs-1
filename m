From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pomegranate: 1.1.0 -> 1.1.2
Date: Mon, 07 Jul 2025 08:12:31 +0000
Message-ID: <423138.patch.a3367ef838be@nixpkgs.nixlore.dev>
In-Reply-To: <423138@nixpkgs.nixlore.dev>
References: <423138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423138/commits/a3367ef838be7c775d10e25ce1f86bcd8b584a53
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff:
https://github.com/jmschrei/pomegranate/compare/v1.1.0...e9162731f4f109b7b17ecffde768734cacdb839b
---
 .../python-modules/pomegranate/default.nix    | 30 +++++++++++++++++--
 1 file changed, 27 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/pomegranate/default.nix b/pkgs/development/python-modules/pomegranate/default.nix
index 62b8c9f260e0..cd1dc05dec77 100644
--- a/pkgs/development/python-modules/pomegranate/default.nix
+++ b/pkgs/development/python-modules/pomegranate/default.nix
@@ -21,16 +21,40 @@
 
 buildPythonPackage rec {
   pname = "pomegranate";
-  version = "1.1.0";
+  version = "1.1.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     repo = "pomegranate";
     owner = "jmschrei";
-    tag = "v${version}";
-    hash = "sha256-p2Gn0FXnsAHvRUeAqx4M1KH0+XvDl3fmUZZ7MiMvPSs=";
+    # tag = "v${version}";
+    # No tag for 1.1.2
+    rev = "e9162731f4f109b7b17ecffde768734cacdb839b";
+    hash = "sha256-vVoAoZ+mph11ZfINT+yxRyk9rXv6FBDgxBz56P2K95Y=";
   };
 
+  # _pickle.UnpicklingError: Weights only load failed.
+  # https://pytorch.org/docs/stable/generated/torch.load.html
+  postPatch = ''
+    substituteInPlace \
+      tests/distributions/test_bernoulli.py \
+      tests/distributions/test_categorical.py \
+      tests/distributions/test_exponential.py \
+      tests/distributions/test_gamma.py \
+      tests/distributions/test_independent_component.py \
+      tests/distributions/test_normal_diagonal.py \
+      tests/distributions/test_normal_full.py \
+      tests/distributions/test_poisson.py \
+      tests/distributions/test_student_t.py \
+      tests/distributions/test_uniform.py \
+      tests/test_bayes_classifier.py \
+      tests/test_gmm.py \
+      tests/test_kmeans.py \
+      --replace-fail \
+        'torch.load(".pytest.torch")' \
+        'torch.load(".pytest.torch", weights_only=False)'
+  '';
+
   build-system = [ setuptools ];
 
   dependencies = [
