From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] python311Packages.scipy-numpy_2: init at 1.14.0
Date: Mon, 15 Jul 2024 17:45:30 +0000
Message-ID: <327437.patch.bd5e710dcd63@nixpkgs.nixlore.dev>
In-Reply-To: <327437@nixpkgs.nixlore.dev>
References: <327437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327437/commits/bd5e710dcd63c4a4b9cbc6bb5c4a37457543f483
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/scipy/default.nix | 4 ++--
 pkgs/top-level/python-packages.nix                | 5 +++++
 2 files changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/scipy/default.nix b/pkgs/development/python-modules/scipy/default.nix
index 43e256b1fba6..0119e9e744ab 100644
--- a/pkgs/development/python-modules/scipy/default.nix
+++ b/pkgs/development/python-modules/scipy/default.nix
@@ -58,7 +58,7 @@ let
   # Additional cross compilation related properties that scipy reads in scipy/meson.build
   crossFileScipy = writeText "cross-file-scipy.conf" ''
     [properties]
-    numpy-include-dir = '${numpy}/${python.sitePackages}/numpy/core/include'
+    numpy-include-dir = '${numpy}/${numpy.coreIncludeDir}'
     pythran-include-dir = '${pythran}/${python.sitePackages}/pythran'
     host-python-path = '${python.interpreter}'
     host-python-version = '${python.pythonVersion}'
@@ -89,7 +89,7 @@ buildPythonPackage {
   # both numpy 2 and numpy 1 should work, but they seem to worry about numpy
   # incompatibilities that we here with Nixpkgs' Python ecosystem, shouldn't
   # experience.
-  postPatch = ''
+  postPatch = lib.optionalString (!numpy.isNumpy2) ''
     substituteInPlace pyproject.toml \
       --replace-fail 'numpy>=2.0.0rc1,' 'numpy' \
   '';
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 4548ce3f5bef..ff4f898f5f03 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -13956,6 +13956,11 @@ self: super: with self; {
 
   scipy = callPackage ../development/python-modules/scipy { };
 
+  scipy-numpy_2 = self.scipy.override {
+    numpy = numpy_2;
+    pythran = pythran-numpy_2;
+  };
+
   scmrepo = callPackage ../development/python-modules/scmrepo { };
 
   scour = callPackage ../development/python-modules/scour { };
