From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Sage: Fix on Darwin
Date: Mon, 02 Sep 2024 16:39:28 +0000
Message-ID: <264126.c2325085625@nixpkgs.nixlore.dev>
In-Reply-To: <264126@nixpkgs.nixlore.dev>
References: <264126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264126#issuecomment-2325085625
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the `sympow` suggestion wasn't applied verbatim, because there's still a red X on this PR. I don't mind alternate formatting as long as we get a green tick in the `nixfmt-check` PR check. You can see the GitHub CI log for instructions on how to run `nixfmt-rfc-check`.

More worrying are the Giac-related sage test failures. For example:
```
**********************************************************************
File "/nix/store/qb6ad55k9xdrpy44hx3by2gxk7r3grqz-sage-src-10.3/src/sage/libs/giac/giac.pyx", line 303, in sage.libs.giac.giac._giac
Failed example:
    A[2,3] = 33; A[0,2] = '2/7' # set non zero entries of the sparse matrix
Exception raised:
    Traceback (most recent call last):
      File "/nix/store/yihsym29ypwq1l41ys0phw5wa0hl136i-python3-3.12.4-env/lib/python3.12/site-packages/sage/doctest/forker.py", line 712, in _run
        self.compile_and_execute(example, compiler, test.globs)
      File "/nix/store/yihsym29ypwq1l41ys0phw5wa0hl136i-python3-3.12.4-env/lib/python3.12/site-packages/sage/doctest/forker.py", line 1147, in compile_and_execute
        exec(compiled, globs)
      File "<doctest sage.libs.giac.giac._giac[29]>", line 1, in <module>
        A[Integer(2),Integer(3)] = Integer(33); A[Integer(0),Integer(2)] = '2/7' # set non zero entries of the sparse matrix
                                                ~^^^^^^^^^^^^^^^^^^^^^^^
      File "sage/libs/giac/giac.pyx", line 1042, in sage.libs.giac.giac.Pygen.__setitem__ (build/cythonized/sage/libs/giac/giac.cpp:164286)
        GIAC_sto(v,g,1,context_ptr)
    RuntimeError: bad_function_call
```
and
```
sage -t --long --random-seed=220277908603107882552103743915235334071 /nix/store/qb6ad55k9xdrpy44hx3by2gxk7r3grqz-sage-src-10.3/src/sage/calculus/calculus.py
**********************************************************************
File "/nix/store/qb6ad55k9xdrpy44hx3by2gxk7r3grqz-sage-src-10.3/src/sage/calculus/calculus.py", line 1855, in sage.calculus.calculus.inverse_laplace
Failed example:
    inverse_laplace((2*s^2*exp(-2*s) - exp(-s))/(s^3+1), s, t,
                    algorithm='giac')
Expected:
    -1/3*(sqrt(3)*e^(1/2*t - 1/2)*sin(1/2*sqrt(3)*(t - 1))
     - cos(1/2*sqrt(3)*(t - 1))*e^(1/2*t - 1/2) + e^(-t + 1))*heaviside(t - 1)
     + 2/3*(2*cos(1/2*sqrt(3)*(t - 2))*e^(1/2*t - 1) + e^(-t + 2))*heaviside(t - 2)
Got:
    Giac crashed -- automatically restarting.
    sage34*dirac_delta(sage36)
```
It's possible one of the errors is a side-effect of the other, but at least one should be real.

In unrelated news, unfortunately Sage recently broke on master due to the Cython 3.0.11 upgrade and I might have to update it to 10.4 to apply https://github.com/sagemath/sage/pull/38500. But if Sage tests pass on this branch, I don't see any problem in merging this PR. Note that you'll have to autosquash the fixup commits, since GitHub does not do that automatically.
