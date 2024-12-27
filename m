From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: octavePackages.ltfat (darwin)
Date: Fri, 27 Dec 2024 21:22:19 +0000
Message-ID: <368187.c2564040337@nixpkgs.nixlore.dev>
In-Reply-To: <368187@nixpkgs.nixlore.dev>
References: <368187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/368187#issuecomment-2564040337
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I get 0 failures when run on aarch64-darwin outside of the sandbox which I guess is due to sandbox and perhaps just having some dependancies which weren't available in the checkPhase.

how do I run the tests for `ltfat`?

./result/bin/octave-cli --eval __run_test_suite__
```
Failure Summary:

  libinterp/corefcn/conv2.cc-tst ................................. pass   48/51  
                                                    (reported bug) XFAIL   3
  libinterp/corefcn/data.cc-tst .................................. pass 1242/1248
                                                    (reported bug) XFAIL   6
  libinterp/corefcn/file-io.cc-tst ............................... pass  100/101 
                                                    (reported bug) XFAIL   1
  libinterp/corefcn/gsvd.cc-tst .................................. pass   45/46  
                                                    (reported bug) XFAIL   1
  libinterp/corefcn/inv.cc-tst ................................... pass   60/62  
                                                    (reported bug) XFAIL   2
  libinterp/corefcn/mappers.cc-tst ............................... pass  414/420 
                                                    (reported bug) XFAIL   6
  libinterp/corefcn/max.cc-tst ................................... pass  111/114 
                                                    (reported bug) XFAIL   3
  libinterp/corefcn/pr-output.cc-tst ............................. pass   12/13  
                                                    (reported bug) XFAIL   1
  libinterp/corefcn/regexp.cc-tst ................................ pass  121/122 
                                                    (reported bug) XFAIL   1
  libinterp/corefcn/sparse-xpow.cc-tst ........................... pass    3/5   
                                                    (reported bug) XFAIL   2
  libinterp/octave-value/ov-java.cc-tst .......................... pass   14/15  
                                                    (reported bug) XFAIL   1
  libinterp/parse-tree/pt-tm-const.cc-tst ........................ pass  202/203 
                                                    (reported bug) XFAIL   1
  general/interp2.m .............................................. pass   60/62  
                                                    (reported bug) XFAIL   2
  general/logspace.m ............................................. pass   10/12  
                                                    (reported bug) XFAIL   2
  plot/appearance/camlookat.m .................................... pass    9/10  
                                                    (reported bug) XFAIL   1
  plot/draw/isosurface.m ......................................... pass   29/30  
                                                    (reported bug) XFAIL   1
  specfun/gammainc.m ............................................. pass   87/88  
                                                    (reported bug) XFAIL   1
  specfun/realpow.m .............................................. pass    6/7   
                                                    (reported bug) XFAIL   1
  statistics/mean.m .............................................. pass   79/80  
                                                    (reported bug) XFAIL   1
  statistics/normalize.m ......................................... pass   99/101 
                                                    (reported bug) XFAIL   2
  testfun/test.m ................................................. pass   56/57  
                                                    (reported bug) XFAIL   1
  fixed/bug-49379/bug-49379.tst .................................. pass    0/1   
                                                    (reported bug) XFAIL   1
  fixed/classdef/classdef.tst .................................... pass   35/38  
                                                    (reported bug) XFAIL   3
  fixed/classdef-debug/test_classdef_breakpoints.tst ............. pass    2/4   
                                                    (reported bug) XFAIL   2
  fixed/fcn-handle/bug-51567.tst ................................. pass    0/2   
                                                    (reported bug) XFAIL   2
  fixed/eval-command.tst ......................................... pass   13/16  
                                                    (reported bug) XFAIL   3
  fixed/io.tst ................................................... pass  172/173 
                                                    (reported bug) XFAIL   1

Summary:

  PASS                            18973
  FAIL                                0
  XFAIL (reported bug)               52
  SKIP (missing feature)             13
  SKIP (run-time condition)          51

See the file /Users/rob/src/nixpkgs.1/fntests.log for additional details.

XFAIL items are known bugs or expected failures.
Bug report numbers may be found in the log file:
fntests.log
Please help improve Octave by contributing fixes for them.

Tests are often skipped because required features were
disabled or were not present when Octave was built.
The configure script should have printed a summary
indicating which dependencies were not found.

129 (of 898) .m files have no tests.

Please help improve Octave by contributing tests for these files
(see the list in the file fntests.log).

```
