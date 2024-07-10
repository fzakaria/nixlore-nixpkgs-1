From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.cvxpy: 1.4.3 -> 1.5.2
Date: Wed, 10 Jul 2024 12:18:02 +0000
Message-ID: <325493.c2220362138@nixpkgs.nixlore.dev>
In-Reply-To: <325493@nixpkgs.nixlore.dev>
References: <325493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325493#issuecomment-2220362138
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

just use numpy and patch out the version requirement.

some cvxpy tests still fail with diff due to using scipy 1.14 removed keyword
```
=========================== short test summary info ============================
FAILED cvxpy/tests/test_KKT.py::TestKKT_SDPs::test_sdp_1max - TypeError: eigvalsh() got an unexpected keyword argument 'eigvals'
FAILED cvxpy/tests/test_KKT.py::TestKKT_SDPs::test_sdp_1min - TypeError: eigvalsh() got an unexpected keyword argument 'eigvals'
FAILED cvxpy/tests/test_KKT.py::TestKKT_SDPs::test_sdp_2 - TypeError: eigvalsh() got an unexpected keyword argument 'eigvals'
FAILED cvxpy/tests/test_KKT.py::TestKKT_Flags::test_kkt_nsd_var - TypeError: eigvalsh() got an unexpected keyword argument 'eigvals'
FAILED cvxpy/tests/test_KKT.py::TestKKT_Flags::test_kkt_psd_var - TypeError: eigvalsh() got an unexpected keyword argument 'eigvals'
FAILED cvxpy/tests/test_complex.py::TestComplex::test_eigval_atoms - TypeError: eigvalsh() got an unexpected keyword argument 'eigvals'
FAILED cvxpy/tests/test_conic_solvers.py::TestSCS::test_psd_constraint - TypeError: eigvalsh() got an unexpected keyword argument 'eigvals'
FAILED cvxpy/tests/test_conic_solvers.py::TestSCS::test_quad_obj - AttributeError: 'csc_matrix' object has no attribute 'A'
FAILED cvxpy/tests/test_conic_solvers.py::TestSCS::test_scs_sdp_1min - TypeError: eigvalsh() got an unexpected keyword argument 'eigvals'
FAILED cvxpy/tests/test_conic_solvers.py::TestSCS::test_scs_sdp_2 - TypeError: eigvalsh() got an unexpected keyword argument 'eigvals'
FAILED cvxpy/tests/test_conic_solvers.py::TestSCS::test_scs_sdp_pcp_1 - TypeError: eigvalsh() got an unexpected keyword argument 'eigvals'
FAILED cvxpy/tests/test_conic_solvers.py::TestClarabel::test_clarabel_sdp_1min - TypeError: eigvalsh() got an unexpected keyword argument 'eigvals'
FAILED cvxpy/tests/test_conic_solvers.py::TestClarabel::test_clarabel_sdp_2 - TypeError: eigvalsh() got an unexpected keyword argument 'eigvals'
FAILED cvxpy/tests/test_constant_atoms.py::test_constant_atoms[atom_info25-Minimize] - TypeError: eigvalsh() got an unexpected keyword argument 'eigvals'
FAILED cvxpy/tests/test_constant_atoms.py::test_constant_atoms[atom_info26-Minimize] - TypeError: eigvalsh() got an unexpected keyword argument 'eigvals'
FAILED cvxpy/tests/test_constant_atoms.py::test_constant_atoms[atom_info27-Minimize] - TypeError: eigvalsh() got an unexpected keyword argument 'eigvals'
FAILED cvxpy/tests/test_constant_atoms.py::test_constant_atoms[atom_info125-Maximize] - TypeError: eigvalsh() got an unexpected keyword argument 'eigvals'
FAILED cvxpy/tests/test_constant_atoms.py::test_constant_atoms[atom_info126-Maximize] - TypeError: eigvalsh() got an unexpected keyword argument 'eigvals'
FAILED cvxpy/tests/test_constraints.py::TestConstraints::test_nsd_constraint - TypeError: eigvalsh() got an unexpected keyword argument 'eigvals'
FAILED cvxpy/tests/test_constraints.py::TestConstraints::test_psd_constraint - TypeError: eigvalsh() got an unexpected keyword argument 'eigvals'
FAILED cvxpy/tests/test_dqcp.py::TestDqcp::test_condition_number - TypeError: eigvalsh() got an unexpected keyword argument 'eigvals'
FAILED cvxpy/tests/test_dqcp.py::TestDqcp::test_gen_lambda_max_matrix_completion - TypeError: eigh() got an unexpected keyword argument 'eigvals'
FAILED cvxpy/tests/test_problem.py::TestProblem::test_sdp_symmetry - TypeError: eigvalsh() got an unexpected keyword argument 'eigvals'
FAILED cvxpy/tests/test_von_neumann_entr.py::Test_von_neumann_entr::test_3_approx_real - TypeError: eigvalsh() got an unexpected keyword argument 'eigvals'
== 24 failed, 1038 passed, 315 skipped, 8 deselected, 1613 warnings in 25.05s ==
7e-10, abstol=1.2e-09).
Runtime: 0.000061 seconds.

```
diff
```diff
diff --git a/pkgs/development/python-modules/cvxpy/default.nix b/pkgs/development/python-modules/cvxpy/default.nix
index eebab51885ee..7679585b6713 100644
--- a/pkgs/development/python-modules/cvxpy/default.nix
+++ b/pkgs/development/python-modules/cvxpy/default.nix
@@ -5,7 +5,6 @@
   pythonOlder,
 
   # build-system
-  numpy_2,
 
   # dependencies
   clarabel,
@@ -38,11 +37,11 @@ buildPythonPackage rec {
 
   # we need to patch out numpy version caps from upstream
   postPatch = ''
-    sed -i 's/\(numpy>=[0-9.]*\),<[0-9.]*;/\1;/g' pyproject.toml
+    substituteInPlace pyproject.toml --replace-warn "numpy >= 2.0.0" "numpy"
   '';
 
   build-system = [
-    numpy_2
+    numpy
     setuptools
     wheel
     pybind11
diff --git a/pkgs/development/python-modules/scs/default.nix b/pkgs/development/python-modules/scs/default.nix
index 2ee30a421478..efa84c7e4f57 100644
--- a/pkgs/development/python-modules/scs/default.nix
+++ b/pkgs/development/python-modules/scs/default.nix
@@ -6,7 +6,6 @@
 
   # build-system
   meson-python,
-  numpy_2,
   pkg-config,
 
   # buildInputs
@@ -35,9 +34,13 @@ buildPythonPackage rec {
     fetchSubmodules = true;
   };
 
+  postPatch = ''
+    substituteInPlace pyproject.toml --replace-warn "numpy >= 2.0.0" "numpy"
+  '';
+
   build-system = [
     meson-python
-    numpy_2
+    numpy
     pkg-config
   ];
 
```
