From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] swig4: 4.0.2 -> 4.2.1
Date: Fri, 07 Jun 2024 05:52:36 +0000
Message-ID: <277049.c2154132447@nixpkgs.nixlore.dev>
In-Reply-To: <277049@nixpkgs.nixlore.dev>
References: <277049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277049#issuecomment-2154132447
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Find below a few findings, thoughts, questions related to the build failures posted above:

* `kicad-base` fails with `Could NOT find ngspice (missing: NGSPICE_INCLUDE_DIR NGSPICE_LIBRARY NGSPICE_DLL)`. The package provides a `withNgspice` option. Has `ngspice` become a non-optional requirement or is different way to en- or disable support during build needed?
* `or-tools` fails with `Error: Syntax error in input(3).` Would `or-tools` need an update to work with the updated swig?
```
     [  5%] Generate C++ protocol buffer for ortools/scheduling/rcpsp.proto
* /tmp/nix-build-or-tools-9.4.drv-0/source/ortools/linear_solver/linear_solver.h:802: Error: Syntax error in input(3).
  make[2]: *** [ortools/linear_solver/python/CMakeFiles/pywraplp_swig_compilation.dir/build.make:76: ortools/linear_solver/python/CMakeFiles/* pywraplp.dir/linear_solverPYTHON.stamp] Error 
  ```
* `txtai` and `pytorch-metric-learning` dependency `faiss` fails with `ModuleNotFoundError: No module named 'distutils'`. Would a `substituteInPlace` for `"distutils" "setuptools._distutils"` fix this?
