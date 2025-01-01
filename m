From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.nbmake: disable parallelism
Date: Wed, 01 Jan 2025 16:06:17 +0000
Message-ID: <369950.c2567063077@nixpkgs.nixlore.dev>
In-Reply-To: <369950@nixpkgs.nixlore.dev>
References: <369950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369950#issuecomment-2567063077
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can we drop the pytest-xdist dependency instead?

Sure, then we need to disable only one test which consistently fails without ptytest-xdist

Build log
```
nbmake> =================================== FAILURES ===================================                                                                                                                          
nbmake> ____________________ test_when_parallel_passing_nbs_then_ok ____________________                                                                                                                          
nbmake>                                                                                                                                                                                                           
nbmake> pytester = <Pytester PosixPath('/build/pytest-of-nixbld/pytest-0/test_when_parallel_passing_nbs_then_ok0')>                                                                                               
nbmake> testdir2 = None                                                                                                                                                                                           
nbmake>                                                                                                                                                                                                           
nbmake>     def test_when_parallel_passing_nbs_then_ok(pytester: Pytester, testdir2: Never):                                                                                                                      
nbmake>         [write_nb(passing_nb, Path(f"{i}.ipynb")) for i in range(20)]                                                                                                                                     
nbmake>                                                                                                                                                                                                           
nbmake>         hook_recorder = pytester.inline_run("--nbmake", "-n=auto")                                                                                                                                        
nbmake>                                                                                                                                                                                                           
nbmake> >       assert hook_recorder.ret == ExitCode.OK                                                                                                                                                           
nbmake> E       AssertionError: assert <ExitCode.USAGE_ERROR: 4> == <ExitCode.OK: 0>                                                                                                                              
nbmake> E        +  where <ExitCode.USAGE_ERROR: 4> = <class '_pytest.pytester.Pytester.inline_run.<locals>.reprec'>.ret                                                                                          
nbmake> E        +  and   <ExitCode.OK: 0> = ExitCode.OK                                                                                                                                                          
nbmake>                                                                                                                                                                                                           
nbmake> /build/source/tests/test_pytest_plugin.py:61: AssertionError                                                                                                                                              
nbmake> ----------------------------- Captured stderr call -----------------------------                                                                                                                          
nbmake> ERROR: usage: pytest [options] [file_or_dir] [file_or_dir] [...]                                                                                                                                          
nbmake> pytest: error: unrecognized arguments: -n=auto                                                                                                                                                            
nbmake>   inifile: None                                                                                                                                                                                           
nbmake>   rootdir: /build/pytest-of-nixbld/pytest-0/test_when_parallel_passing_nbs_then_ok0                                                                                                                       
nbmake>                                                                                                                                                                                                           
nbmake> =========================== short test summary info ============================                                                                                                                          
nbmake> FAILED tests/test_pytest_plugin.py::test_when_parallel_passing_nbs_then_ok - AssertionError: assert <ExitCode.USAGE_ERROR: 4> == <ExitCode.OK: 0>                                                         
```
> Instead of choosing an eval, select the jobs tab and search there across multiple evals.

Thanks!
