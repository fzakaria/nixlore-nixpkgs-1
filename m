From: "b-rodrigues" <b-rodrigues@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.rpy2: add zstd
Date: Mon, 05 May 2025 20:28:15 +0000
Message-ID: <403646.c2852255008@nixpkgs.nixlore.dev>
In-Reply-To: <403646@nixpkgs.nixlore.dev>
References: <403646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403646#issuecomment-2852255008
X-GitHub-Login: b-rodrigues
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Built sage on both x86-linux and aarch64-darwin. It’s ok on linux, but the build failed on aarch64-darwin due to some test. Tried it again, and the second time it worked. So there seems to be some flaky test for sage on darwin. So I don’t know if that’s an issue that the maintainers of sage are already aware of or not.
> 
> Do you remember which test failed?

Run the build again, and it failed this time around:

```
sage -t --long --warn-long 30.0 --random-seed=191821661734391574338507465572033333578 /nix/store/2rz1qz2q2f1yyyifhch1mrfrrqq26h9k-sage-src-10.6/src/sage/typeset/ascii_art.py
    [28 tests, 1.62s wall]
sage -t --long --warn-long 30.0 --random-seed=191821661734391574338507465572033333578 /nix/store/2rz1qz2q2f1yyyifhch1mrfrrqq26h9k-sage-src-10.6/src/sage/typeset/symbols.py
    [28 tests, 0.04s wall]
sage -t --long --warn-long 30.0 --random-seed=191821661734391574338507465572033333578 /nix/store/2rz1qz2q2f1yyyifhch1mrfrrqq26h9k-sage-src-10.6/src/sage/typeset/character_art_factory.py
    [58 tests, 1.78s wall]
sage -t --long --warn-long 30.0 --random-seed=191821661734391574338507465572033333578 /nix/store/2rz1qz2q2f1yyyifhch1mrfrrqq26h9k-sage-src-10.6/src/sage/typeset/unicode_characters.py
    [27 tests, 0.01s wall]
sage -t --long --warn-long 30.0 --random-seed=191821661734391574338507465572033333578 /nix/store/2rz1qz2q2f1yyyifhch1mrfrrqq26h9k-sage-src-10.6/src/sage/version.py
    [0 tests, 0.00s wall]
sage -t --long --warn-long 30.0 --random-seed=191821661734391574338507465572033333578 /nix/store/2rz1qz2q2f1yyyifhch1mrfrrqq26h9k-sage-src-10.6/src/sage_docbuild/__init__.py
    [0 tests, 0.00s wall]
sage -t --long --warn-long 30.0 --random-seed=191821661734391574338507465572033333578 /nix/store/2rz1qz2q2f1yyyifhch1mrfrrqq26h9k-sage-src-10.6/src/sage_docbuild/build_options.py
    [0 tests, 0.00s wall]
sage -t --long --warn-long 30.0 --random-seed=191821661734391574338507465572033333578 /nix/store/2rz1qz2q2f1yyyifhch1mrfrrqq26h9k-sage-src-10.6/src/sage_docbuild/conf.py
    [4 tests, 0.02s wall]
sage -t --long --warn-long 30.0 --random-seed=191821661734391574338507465572033333578 /nix/store/2rz1qz2q2f1yyyifhch1mrfrrqq26h9k-sage-src-10.6/src/sage_docbuild/ext/__init__.py
    [0 tests, 0.00s wall]
sage -t --long --warn-long 30.0 --random-seed=191821661734391574338507465572033333578 /nix/store/2rz1qz2q2f1yyyifhch1mrfrrqq26h9k-sage-src-10.6/src/sage_docbuild/ext/inventory_builder.py
    [0 tests, 0.01s wall]
sage -t --long --warn-long 30.0 --random-seed=191821661734391574338507465572033333578 /nix/store/2rz1qz2q2f1yyyifhch1mrfrrqq26h9k-sage-src-10.6/src/sage_docbuild/ext/multidocs.py
    [0 tests, 0.03s wall]
sage -t --long --warn-long 30.0 --random-seed=191821661734391574338507465572033333578 /nix/store/2rz1qz2q2f1yyyifhch1mrfrrqq26h9k-sage-src-10.6/src/sage/typeset/unicode_art.py
    [18 tests, 2.71s wall]
sage -t --long --warn-long 30.0 --random-seed=191821661734391574338507465572033333578 /nix/store/2rz1qz2q2f1yyyifhch1mrfrrqq26h9k-sage-src-10.6/src/sage_docbuild/builders.py
    [20 tests, 0.14s wall]
sage -t --long --warn-long 30.0 --random-seed=191821661734391574338507465572033333578 /nix/store/2rz1qz2q2f1yyyifhch1mrfrrqq26h9k-sage-src-10.6/src/sage_docbuild/ext/sage_autodoc.py
    [0 tests, 0.11s wall]
sage -t --long --warn-long 30.0 --random-seed=191821661734391574338507465572033333578 /nix/store/2rz1qz2q2f1yyyifhch1mrfrrqq26h9k-sage-src-10.6/src/sage_docbuild/vendor.py
    [0 tests, 0.00s wall]
sage -t --long --warn-long 30.0 --random-seed=191821661734391574338507465572033333578 /nix/store/2rz1qz2q2f1yyyifhch1mrfrrqq26h9k-sage-src-10.6/src/sage_docbuild/sphinxbuild.py
    [17 tests, 0.31s wall]
sage -t --long --warn-long 30.0 --random-seed=191821661734391574338507465572033333578 /nix/store/2rz1qz2q2f1yyyifhch1mrfrrqq26h9k-sage-src-10.6/src/sage/topology/simplicial_complex.py
    [682 tests, 15.39s wall]
sage -t --long --warn-long 30.0 --random-seed=191821661734391574338507465572033333578 /nix/store/2rz1qz2q2f1yyyifhch1mrfrrqq26h9k-sage-src-10.6/src/sage_docbuild/utils.py
    [12 tests, 0.85s wall]
sage -t --long --warn-long 30.0 --random-seed=191821661734391574338507465572033333578 /nix/store/2rz1qz2q2f1yyyifhch1mrfrrqq26h9k-sage-src-10.6/src/sage/topology/simplicial_complex_examples.py
    [156 tests, 16.89s wall]
sage -t --long --warn-long 30.0 --random-seed=191821661734391574338507465572033333578 /nix/store/2rz1qz2q2f1yyyifhch1mrfrrqq26h9k-sage-src-10.6/src/sage/topology/moment_angle_complex.py
    [112 tests, 30.07s wall]
sage -t --long --warn-long 30.0 --random-seed=191821661734391574338507465572033333578 /nix/store/2rz1qz2q2f1yyyifhch1mrfrrqq26h9k-sage-src-10.6/src/sage/tests/cmdline.py
    [172 tests, 63.53s wall]
sage -t --long --warn-long 30.0 --random-seed=191821661734391574338507465572033333578 /nix/store/2rz1qz2q2f1yyyifhch1mrfrrqq26h9k-sage-src-10.6/src/sage/schemes/curves/projective_curve.py
**********************************************************************
File "/nix/store/2rz1qz2q2f1yyyifhch1mrfrrqq26h9k-sage-src-10.6/src/sage/schemes/curves/projective_curve.py", line 1403, in sage.schemes.curves.projective_curve.ProjectivePlaneCurve.ordinary_model
Warning: slow doctest:
    C.ordinary_model() # long time (5 seconds)
Test ran for 585.06s cpu, 758.12s wall
Check ran for 0.00s cpu, 0.00s wall
    [498 tests, 810.81s wall]
----------------------------------------------------------------------
sage -t --long --warn-long 30.0 --random-seed=191821661734391574338507465572033333578 /nix/store/2rz1qz2q2f1yyyifhch1mrfrrqq26h9k-sage-src-10.6/src/sage/rings/factorint_pari.pyx  # 1 doctest failed
----------------------------------------------------------------------
Total time for all tests: 3796.3 seconds
    cpu time: 17817.5 seconds
    cumulative wall time: 27749.3 seconds
Features detected for doctesting: conway_polynomials,cvxopt,database_cremona_mini_ellcurve,database_ellcurves,database_graphs,fpylll,gap_package_atlasrep,gap_package_polenta,gap_package_polycyclic,gfan,giac,jupyter_sphinx,lrcalc_python,mpmath,nauty,networkx,numpy,palp,pexpect,pillow,polytopes_db,pplpy,primecountpy,ptyprocess,pyparsing,rpy2,rubiks,sage.combinat,sage.geometry.polyhedron,sage.graphs,sage.groups,sage.libs.braiding,sage.libs.ecl,sage.libs.flint,sage.libs.gap,sage.libs.homfly,sage.libs.linbox,sage.libs.m4ri,sage.libs.ntl,sage.libs.pari,sage.libs.singular,sage.misc.cython,sage.modular,sage.modules,sage.numerical.mip,sage.plot,sage.rings.complex_double,sage.rings.finite_rings,sage.rings.function_field,sage.rings.number_field,sage.rings.padics,sage.rings.polynomial.pbori,sage.rings.real_double,sage.rings.real_mpfr,sage.schemes,sage.symbolic,scipy,singular,sphinx,sympy,threejs
error: builder for '/nix/store/sr55q423qr4f8b03a007aid70myp7bds-sage-tests-10.6.drv' failed with exit code 1;
       last 25 log lines:
       > sage -t --long --warn-long 30.0 --random-seed=191821661734391574338507465572033333578 /nix/store/2rz1qz2q2f1yyyifhch1mrfrrqq26h9k-sage-src-10.6/src/sage/topology/simplicial_complex.py
       >     [682 tests, 15.39s wall]
       > sage -t --long --warn-long 30.0 --random-seed=191821661734391574338507465572033333578 /nix/store/2rz1qz2q2f1yyyifhch1mrfrrqq26h9k-sage-src-10.6/src/sage_docbuild/utils.py
       >     [12 tests, 0.85s wall]
       > sage -t --long --warn-long 30.0 --random-seed=191821661734391574338507465572033333578 /nix/store/2rz1qz2q2f1yyyifhch1mrfrrqq26h9k-sage-src-10.6/src/sage/topology/simplicial_complex_examples.py
       >     [156 tests, 16.89s wall]
       > sage -t --long --warn-long 30.0 --random-seed=191821661734391574338507465572033333578 /nix/store/2rz1qz2q2f1yyyifhch1mrfrrqq26h9k-sage-src-10.6/src/sage/topology/moment_angle_complex.py
       >     [112 tests, 30.07s wall]
       > sage -t --long --warn-long 30.0 --random-seed=191821661734391574338507465572033333578 /nix/store/2rz1qz2q2f1yyyifhch1mrfrrqq26h9k-sage-src-10.6/src/sage/tests/cmdline.py
       >     [172 tests, 63.53s wall]
       > sage -t --long --warn-long 30.0 --random-seed=191821661734391574338507465572033333578 /nix/store/2rz1qz2q2f1yyyifhch1mrfrrqq26h9k-sage-src-10.6/src/sage/schemes/curves/projective_curve.py
       > **********************************************************************
       > File "/nix/store/2rz1qz2q2f1yyyifhch1mrfrrqq26h9k-sage-src-10.6/src/sage/schemes/curves/projective_curve.py", line 1403, in sage.schemes.curves.projective_curve.ProjectivePlaneCurve.ordinary_model
       > Warning: slow doctest:
       >     C.ordinary_model() # long time (5 seconds)
       > Test ran for 585.06s cpu, 758.12s wall
       > Check ran for 0.00s cpu, 0.00s wall
       >     [498 tests, 810.81s wall]
       > ----------------------------------------------------------------------
       > sage -t --long --warn-long 30.0 --random-seed=191821661734391574338507465572033333578 /nix/store/2rz1qz2q2f1yyyifhch1mrfrrqq26h9k-sage-src-10.6/src/sage/rings/factorint_pari.pyx  # 1 doctest failed
       > ----------------------------------------------------------------------
       > Total time for all tests: 3796.3 seconds
       >     cpu time: 17817.5 seconds
       >     cumulative wall time: 27749.3 seconds
       > Features detected for doctesting: conway_polynomials,cvxopt,database_cremona_mini_ellcurve,database_ellcurves,database_graphs,fpylll,gap_package_atlasrep,gap_package_polenta,gap_package_polycyclic,gfan,giac,jupyter_sphinx,lrcalc_python,mpmath,nauty,networkx,numpy,palp,pexpect,pillow,polytopes_db,pplpy,primecountpy,ptyprocess,pyparsing,rpy2,rubiks,sage.combinat,sage.geometry.polyhedron,sage.graphs,sage.groups,sage.libs.braiding,sage.libs.ecl,sage.libs.flint,sage.libs.gap,sage.libs.homfly,sage.libs.linbox,sage.libs.m4ri,sage.libs.ntl,sage.libs.pari,sage.libs.singular,sage.misc.cython,sage.modular,sage.modules,sage.numerical.mip,sage.plot,sage.rings.complex_double,sage.rings.finite_rings,sage.rings.function_field,sage.rings.number_field,sage.rings.padics,sage.rings.polynomial.pbori,sage.rings.real_double,sage.rings.real_mpfr,sage.schemes,sage.symbolic,scipy,singular,sphinx,sympy,threejs
       For full logs, run:
         nix log /nix/store/sr55q423qr4f8b03a007aid70myp7bds-sage-tests-10.6.drv
error: 1 dependencies of derivation '/nix/store/rlhqjj4426lv37amac7bg9gyaxqz5iis-sage-10.6.drv' failed to build
```

i’ll leave this terminal open if this is not enough of the log
