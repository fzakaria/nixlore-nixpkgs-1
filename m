From: "Jonas" <git@finkler.me>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/2]_python312Packages.pymatgen:_2024.7.18_=E2=86=92_202?= =?utf-8?q?4.9.17.1?=
Date: Wed, 02 Oct 2024 09:43:40 +0000
Message-ID: <345897.patch.3ccca87af8c0@nixpkgs.nixlore.dev>
In-Reply-To: <345897@nixpkgs.nixlore.dev>
References: <345897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345897/commits/3ccca87af8c0b7efc7f7900eecb26aab70a0fcec
X-GitHub-Login: Jonas-Finkler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pymatgen/default.nix       | 24 ++++++-------------
 1 file changed, 7 insertions(+), 17 deletions(-)

diff --git a/pkgs/development/python-modules/pymatgen/default.nix b/pkgs/development/python-modules/pymatgen/default.nix
index 303d7680e8d3..3d20e18e8faf 100644
--- a/pkgs/development/python-modules/pymatgen/default.nix
+++ b/pkgs/development/python-modules/pymatgen/default.nix
@@ -31,7 +31,7 @@
 
 buildPythonPackage rec {
   pname = "pymatgen";
-  version = "2024.7.18";
+  version = "2024.9.17.1";
   pyproject = true;
 
   disabled = pythonOlder "3.8";
@@ -40,9 +40,14 @@ buildPythonPackage rec {
     owner = "materialsproject";
     repo = "pymatgen";
     rev = "refs/tags/v${version}";
-    hash = "sha256-LL3cZO3LkmBuGGcO7dhO2Wtgqx9nxLureFpC8EqvS3M";
+    hash = "sha256-o76bGItldcLfgZ5KDw2uL0GJvyljQJEwISR0topVR44=";
   };
 
+  prePatch = ''
+    # Upstream switched to building against numpy2 but should still be compatible with numpy1
+    substituteInPlace pyproject.toml --replace "numpy>=2.1.0" "numpy>=1.26.0"
+  '';
+
   build-system = [ setuptools ];
 
   nativeBuildInputs = [
@@ -87,20 +92,6 @@ buildPythonPackage rec {
     export PATH=$out/bin:$PATH
   '';
 
-  disabledTests = [
-    # presumably won't work with our dir layouts
-    "test_egg_sources_txt_is_complete"
-    # borderline precision failure
-    "test_thermal_conductivity"
-    # AssertionError
-    "test_dict_functionality"
-    "test_mean_field"
-    "test_potcar_not_found"
-    "test_read_write_lobsterin"
-    "test_snl"
-    "test_unconverged"
-  ];
-
   pythonImportsCheck = [ "pymatgen" ];
 
   meta = with lib; {
@@ -109,6 +100,5 @@ buildPythonPackage rec {
     changelog = "https://github.com/materialsproject/pymatgen/releases/tag/v${version}";
     license = licenses.mit;
     maintainers = with maintainers; [ psyanticy ];
-    broken = true; # tests segfault. that's bad.
   };
 }
