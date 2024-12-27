From: "ravenjoad" <ravenjoad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: octavePackages.ltfat (darwin)
Date: Fri, 27 Dec 2024 18:06:58 +0000
Message-ID: <368187.c2563922551@nixpkgs.nixlore.dev>
In-Reply-To: <368187@nixpkgs.nixlore.dev>
References: <368187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/368187#issuecomment-2563922551
X-GitHub-Login: ravenjoad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just ran `nixpkgs-review` on this PR, then once inside the shell, I ran `__run_test_suite__` inside Octave, running all tests for **all** packages (both Octave's built-in tests and add-on packages).

In total there were 15 failing tests, most coming from Octave itself. Only 2 tests were from the miscellaneous package.

```
Failure Summary:

  libinterp/corefcn/conv2.cc-tst ................................. pass   48/51
                                                    (reported bug) XFAIL   3
  libinterp/corefcn/data.cc-tst .................................. pass 1234/1248
                                                                   FAIL    8
                                                    (reported bug) XFAIL   6
  libinterp/corefcn/file-io.cc-tst ............................... pass  101/102
                                                    (reported bug) XFAIL   1
  libinterp/corefcn/gsvd.cc-tst .................................. pass   45/46
                                                    (reported bug) XFAIL   1
  libinterp/corefcn/max.cc-tst ................................... pass  111/114
                                                    (reported bug) XFAIL   3
  libinterp/corefcn/pr-output.cc-tst ............................. pass   12/13
                                                    (reported bug) XFAIL   1
  libinterp/corefcn/regexp.cc-tst ................................ pass  121/122
                                                    (reported bug) XFAIL   1
  libinterp/corefcn/sparse-xpow.cc-tst ........................... pass    4/5
                                                    (reported bug) XFAIL   1
  libinterp/dldfcn/gzip.cc-tst ................................... pass    3/7
                                                                   FAIL    2
                                                    (reported bug) XFAIL   2
  libinterp/parse-tree/pt-tm-const.cc-tst ........................ pass  202/203
                                                    (reported bug) XFAIL   1
  general/interp2.m .............................................. pass   57/59
                                                    (reported bug) XFAIL   2
  miscellaneous/ls.m ............................................. pass    2/3
                                                                   FAIL    1
  miscellaneous/unpack.m ......................................... pass    8/9
                                                                   FAIL    1
  plot/appearance/camlookat.m .................................... pass    9/10
                                                    (reported bug) XFAIL   1
  plot/draw/bar.m ................................................ pass   33/36
                                                    (reported bug) XFAIL   3
  plot/draw/barh.m ............................................... pass   31/38
                                                    (reported bug) XFAIL   7
  plot/draw/isosurface.m ......................................... pass   29/30
                                                    (reported bug) XFAIL   1
  specfun/gammainc.m ............................................. pass   87/88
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
  fixed/publish/publish.tst ...................................... pass    0/2
                                                                   FAIL    2
  fixed/bug-46330.tst ............................................ pass    0/1
                                                                   FAIL    1
  fixed/eval-command.tst ......................................... pass   13/16
                                                    (reported bug) XFAIL   3

Summary:

  PASS                            18624
  FAIL                               15
  XFAIL (reported bug)               50
  SKIP (missing feature)            252
  SKIP (run-time condition)          43
  ```

If someone on aarch64-darwin could run the same tests, that would be great!
