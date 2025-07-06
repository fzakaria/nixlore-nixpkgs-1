From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mpi4py: skip spawn related tests
Date: Sun, 06 Jul 2025 08:36:37 +0000
Message-ID: <422871.rc2188110281@nixpkgs.nixlore.dev>
In-Reply-To: <422871.rc2188092666@nixpkgs.nixlore.dev>
References: <422871@nixpkgs.nixlore.dev> <422871.rc2188092666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422871#discussion_r2188110281
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mpi4py/default.nix b/pkgs/development/python-modules/mpi4py/default.nix
> @@ -40,20 +41,27 @@ buildPythonPackage rec {
>    pythonImportsCheck = [ "mpi4py" ];
>  
>    nativeCheckInputs = [
> -    pytestCheckHook

Three reasons for dropping pytestCheckHook in mpi4py related tests.
1. pytestCheckHook cause tests hung for mpich varient
2. archlinux follow the official Ci https://gitlab.archlinux.org/archlinux/packaging/packages/python-mpi4py/-/blob/main/PKGBUILD?ref_type=heads#L47
3. pytestCheckHook will not run mpi test with multiple cores, i.e. mpiexec -n 2 pytest

Here are some links to how upstream package doing mpi4py related tests in their project
fenics-dolfinx: https://github.com/FEniCS/dolfinx/blob/a6dc610a5cdd10e31c12cf8d0d765235f528ff1a/.github/workflows/redhat.yml#L89
firedrake: https://github.com/firedrakeproject/firedrake/blob/6f853a7370f6ef730a6e6e3bcf01089423abe50d/scripts/firedrake-run-split-tests#L42
vtk: https://gitlab.kitware.com/vtk/vtk/-/blob/master/Filters/Parallel/Testing/Python/CMakeLists.txt?ref_type=heads#L11
netgen: https://github.com/NGSolve/netgen/blob/2ad9f9790fbf9274211e6361bab78b29530e2d07/tests/pytest/CMakeLists.txt#L6
