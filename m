From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.numba: fix compatibility with numpy 2.0.1
Date: Wed, 21 Aug 2024 10:53:25 +0000
Message-ID: <336281.c2301761103@nixpkgs.nixlore.dev>
In-Reply-To: <336281@nixpkgs.nixlore.dev>
References: <336281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336281#issuecomment-2301761103
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ofborg's CI error with aarch64-linux is weird... How come it didn't fail for you @GaetanLepage locally?
```
..................................................................................................................................sss......................................................................../nix/store/58drm3jnmp1mkw1xvijdl4rkwclblaz8-python3-3.12.4-env/lib/python3.12/site-packages/numba/core/typed_passes.py:336: NumbaPerformanceWarning: 
The keyword argument 'parallel=True' was specified but no transformation for parallel execution was possible.
To find out why, try turning on parallel diagnostics, see https://numba.readthedocs.io/en/stable/user/parallel.html#diagnostics for help.
File "../../nix/store/58drm3jnmp1mkw1xvijdl4rkwclblaz8-python3-3.12.4-env/lib/python3.12/site-packages/numba/tests/test_array_analysis.py", line 990:
        def test_impl():
        ^
  warnings.warn(errors.NumbaPerformanceWarning(msg,
./nix/store/58drm3jnmp1mkw1xvijdl4rkwclblaz8-python3-3.12.4-env/lib/python3.12/site-packages/numba/core/typed_passes.py:336: NumbaPerformanceWarning: 
The keyword argument 'parallel=True' was specified but no transformation for parallel execution was possible.
To find out why, try turning on parallel diagnostics, see https://numba.readthedocs.io/en/stable/user/parallel.html#diagnostics for help.
File "../../nix/store/58drm3jnmp1mkw1xvijdl4rkwclblaz8-python3-3.12.4-env/lib/python3.12/site-packages/numba/tests/test_array_analysis.py", line 1053:
        def test_impl():
        ^
  warnings.warn(errors.NumbaPerformanceWarning(msg,
.../nix/store/58drm3jnmp1mkw1xvijdl4rkwclblaz8-python3-3.12.4-env/lib/python3.12/site-packages/numba/core/typed_passes.py:336: NumbaPerformanceWarning: 
The keyword argument 'parallel=True' was specified but no transformation for parallel execution was possible.
To find out why, try turning on parallel diagnostics, see https://numba.readthedocs.io/en/stable/user/parallel.html#diagnostics for help.
File "../../nix/store/58drm3jnmp1mkw1xvijdl4rkwclblaz8-python3-3.12.4-env/lib/python3.12/site-packages/numba/tests/test_array_analysis.py", line 1017:
        # these tests shouldn't throw error in array analysis
        def test_impl1():
        ^
  warnings.warn(errors.NumbaPerformanceWarning(msg,
/nix/store/58drm3jnmp1mkw1xvijdl4rkwclblaz8-python3-3.12.4-env/lib/python3.12/site-packages/numba/core/typed_passes.py:336: NumbaPerformanceWarning: 
The keyword argument 'parallel=True' was specified but no transformation for parallel execution was possible.
To find out why, try turning on parallel diagnostics, see https://numba.readthedocs.io/en/stable/user/parallel.html#diagnostics for help.
File "../../nix/store/58drm3jnmp1mkw1xvijdl4rkwclblaz8-python3-3.12.4-env/lib/python3.12/site-packages/numba/tests/test_array_analysis.py", line 1023:
        def test_impl2(A, a):
        ^
  warnings.warn(errors.NumbaPerformanceWarning(msg,
...s..........sssssssssssssssss...........s.............sssss..ss.............sssssssss..........................ssssssssssssssssssssssssss.........ssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssss.............ssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssss/nix/store/wviq85xs5awfp75mj5sjq9mn1nkqhq12-python3-3.12.4/lib/python3.12/multiprocessing/popen_fork.py:66: DeprecationWarning: This process (pid=8) is multi-threaded, use of fork() may lead to deadlocks in the child.
  self.pid = os.fork()
..........s/nix/store/58drm3jnmp1mkw1xvijdl4rkwclblaz8-python3-3.12.4-env/lib/python3.12/site-packages/numba/core/typed_passes.py:336: NumbaPerformanceWarning: 
The keyword argument 'parallel=True' was specified but no transformation for parallel execution was possible.
To find out why, try turning on parallel diagnostics, see https://numba.readthedocs.io/en/stable/user/parallel.html#diagnostics for help.
File "../../nix/store/58drm3jnmp1mkw1xvijdl4rkwclblaz8-python3-3.12.4-env/lib/python3.12/site-packages/numba/tests/test_remove_dead.py", line 117:
    def test_alias_flat(self):
        def func(A, i):
        ^
  warnings.warn(errors.NumbaPerformanceWarning(msg,
./nix/store/58drm3jnmp1mkw1xvijdl4rkwclblaz8-python3-3.12.4-env/lib/python3.12/site-packages/numba/core/typed_passes.py:336: NumbaPerformanceWarning: 
The keyword argument 'parallel=True' was specified but no transformation for parallel execution was possible.
To find out why, try turning on parallel diagnostics, see https://numba.readthedocs.io/en/stable/user/parallel.html#diagnostics for help.
File "../../nix/store/58drm3jnmp1mkw1xvijdl4rkwclblaz8-python3-3.12.4-env/lib/python3.12/site-packages/numba/tests/test_remove_dead.py", line 193:
    def test_alias_func_ext(self):
        def func(A, i):
        ^
  warnings.warn(errors.NumbaPerformanceWarning(msg,
../nix/store/58drm3jnmp1mkw1xvijdl4rkwclblaz8-python3-3.12.4-env/lib/python3.12/site-packages/numba/core/typed_passes.py:336: NumbaPerformanceWarning: 
The keyword argument 'parallel=True' was specified but no transformation for parallel execution was possible.
To find out why, try turning on parallel diagnostics, see https://numba.readthedocs.io/en/stable/user/parallel.html#diagnostics for help.
File "../../nix/store/58drm3jnmp1mkw1xvijdl4rkwclblaz8-python3-3.12.4-env/lib/python3.12/site-packages/numba/tests/test_remove_dead.py", line 110:
    def test_alias_ravel(self):
        def func(A, i):
        ^
  warnings.warn(errors.NumbaPerformanceWarning(msg,
./nix/store/58drm3jnmp1mkw1xvijdl4rkwclblaz8-python3-3.12.4-env/lib/python3.12/site-packages/numba/core/typed_passes.py:336: NumbaPerformanceWarning: 
The keyword argument 'parallel=True' was specified but no transformation for parallel execution was possible.
To find out why, try turning on parallel diagnostics, see https://numba.readthedocs.io/en/stable/user/parallel.html#diagnostics for help.
File "../../nix/store/58drm3jnmp1mkw1xvijdl4rkwclblaz8-python3-3.12.4-env/lib/python3.12/site-packages/numba/tests/test_remove_dead.py", line 179:
    def test_alias_reshape1(self):
        def func(A, i):
        ^
  warnings.warn(errors.NumbaPerformanceWarning(msg,
./nix/store/58drm3jnmp1mkw1xvijdl4rkwclblaz8-python3-3.12.4-env/lib/python3.12/site-packages/numba/core/typed_passes.py:336: NumbaPerformanceWarning: 
The keyword argument 'parallel=True' was specified but no transformation for parallel execution was possible.
To find out why, try turning on parallel diagnostics, see https://numba.readthedocs.io/en/stable/user/parallel.html#diagnostics for help.
File "../../nix/store/58drm3jnmp1mkw1xvijdl4rkwclblaz8-python3-3.12.4-env/lib/python3.12/site-packages/numba/tests/test_remove_dead.py", line 186:
    def test_alias_reshape2(self):
        def func(A, i):
        ^
  warnings.warn(errors.NumbaPerformanceWarning(msg,
./nix/store/58drm3jnmp1mkw1xvijdl4rkwclblaz8-python3-3.12.4-env/lib/python3.12/site-packages/numba/core/typed_passes.py:336: NumbaPerformanceWarning: 
The keyword argument 'parallel=True' was specified but no transformation for parallel execution was possible.
To find out why, try turning on parallel diagnostics, see https://numba.readthedocs.io/en/stable/user/parallel.html#diagnostics for help.
File "../../nix/store/58drm3jnmp1mkw1xvijdl4rkwclblaz8-python3-3.12.4-env/lib/python3.12/site-packages/numba/tests/test_remove_dead.py", line 124:
    def test_alias_transpose1(self):
        def func(A, i):
        ^
  warnings.warn(errors.NumbaPerformanceWarning(msg,
./nix/store/58drm3jnmp1mkw1xvijdl4rkwclblaz8-python3-3.12.4-env/lib/python3.12/site-packages/numba/core/typed_passes.py:336: NumbaPerformanceWarning: 
The keyword argument 'parallel=True' was specified but no transformation for parallel execution was possible.
To find out why, try turning on parallel diagnostics, see https://numba.readthedocs.io/en/stable/user/parallel.html#diagnostics for help.
File "../../nix/store/58drm3jnmp1mkw1xvijdl4rkwclblaz8-python3-3.12.4-env/lib/python3.12/site-packages/numba/tests/test_remove_dead.py", line 131:
    def test_alias_transpose2(self):
        def func(A, i):
        ^
  warnings.warn(errors.NumbaPerformanceWarning(msg,
./nix/store/58drm3jnmp1mkw1xvijdl4rkwclblaz8-python3-3.12.4-env/lib/python3.12/site-packages/numba/core/typed_passes.py:336: NumbaPerformanceWarning: 
The keyword argument 'parallel=True' was specified but no transformation for parallel execution was possible.
To find out why, try turning on parallel diagnostics, see https://numba.readthedocs.io/en/stable/user/parallel.html#diagnostics for help.
File "../../nix/store/58drm3jnmp1mkw1xvijdl4rkwclblaz8-python3-3.12.4-env/lib/python3.12/site-packages/numba/tests/test_remove_dead.py", line 138:
    def test_alias_transpose3(self):
        def func(A, i):
        ^
  warnings.warn(errors.NumbaPerformanceWarning(msg,
.......................................s...................s...................................../nix/store/58drm3jnmp1mkw1xvijdl4rkwclblaz8-python3-3.12.4-env/lib/python3.12/site-packages/numba/core/typed_passes.py:336: NumbaPerformanceWarning: 
The keyword argument 'parallel=True' was specified but no transformation for parallel execution was possible.
To find out why, try turning on parallel diagnostics, see https://numba.readthedocs.io/en/stable/user/parallel.html#diagnostics for help.
File "../../nix/store/58drm3jnmp1mkw1xvijdl4rkwclblaz8-python3-3.12.4-env/lib/python3.12/site-packages/numba/tests/test_stencils.py", line 75:
    @njit(parallel=True)
    def addone_pjit(a):
    ^
  warnings.warn(errors.NumbaPerformanceWarning(msg,
........./nix/store/58drm3jnmp1mkw1xvijdl4rkwclblaz8-python3-3.12.4-env/lib/python3.12/site-packages/numpy/core/fromnumeric.py:3504: RuntimeWarning: Mean of empty slice.
  return _methods._mean(a, axis=axis, dtype=dtype,
/nix/store/58drm3jnmp1mkw1xvijdl4rkwclblaz8-python3-3.12.4-env/lib/python3.12/site-packages/numpy/core/_methods.py:129: RuntimeWarning: invalid value encountered in scalar divide
  ret = ret.dtype.type(ret / rcount)
.s/nix/store/58drm3jnmp1mkw1xvijdl4rkwclblaz8-python3-3.12.4-env/lib/python3.12/site-packages/numpy/core/fromnumeric.py:3504: RuntimeWarning: Mean of empty slice.
  return _methods._mean(a, axis=axis, dtype=dtype,
/nix/store/58drm3jnmp1mkw1xvijdl4rkwclblaz8-python3-3.12.4-env/lib/python3.12/site-packages/numpy/core/_methods.py:129: RuntimeWarning: invalid value encountered in scalar divide
  ret = ret.dtype.type(ret / rcount)
.s............/nix/store/58drm3jnmp1mkw1xvijdl4rkwclblaz8-python3-3.12.4-env/lib/python3.12/site-packages/numba/core/typed_passes.py:336: NumbaPerformanceWarning: 
The keyword argument 'parallel=True' was specified but no transformation for parallel execution was possible.
To find out why, try turning on parallel diagnostics, see https://numba.readthedocs.io/en/stable/user/parallel.html#diagnostics for help.
File "../../nix/store/58drm3jnmp1mkw1xvijdl4rkwclblaz8-python3-3.12.4-env/lib/python3.12/site-packages/numba/tests/test_stencils.py", line 521:
        """
        def test_impl(A):
        ^
  warnings.warn(errors.NumbaPerformanceWarning(msg,
./nix/store/58drm3jnmp1mkw1xvijdl4rkwclblaz8-python3-3.12.4-env/lib/python3.12/site-packages/numba/core/ir_utils.py:2172: NumbaPendingDeprecationWarning: 
Encountered the use of a type that is scheduled for deprecation: type 'reflected list' found for argument 'b' of function '__numba_stencil_0xffff6ab2a030_6'.
For more information visit https://numba.readthedocs.io/en/stable/reference/deprecation.html#deprecation-of-reflection-for-list-and-set-types
File "<string>", line 1:
<source missing, REPL/exec in use?>
  warnings.warn(NumbaPendingDeprecationWarning(msg, loc=loc))
....ssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssss
======================================================================
ERROR: test_wrapper_address_protocol_libm (numba.tests.test_function_type.TestFunctionTypeExtensions.test_wrapper_address_protocol_libm) [<object object at 0xffff6bb515d0>] (jit={'nopython': True})
Call cos and sinf from standard math library.
----------------------------------------------------------------------
Traceback (most recent call last):
  File "/nix/store/58drm3jnmp1mkw1xvijdl4rkwclblaz8-python3-3.12.4-env/lib/python3.12/site-packages/numba/tests/test_function_type.py", line 625, in test_wrapper_address_protocol_libm
    self.assertEqual(jit_(myeval)(mycos, 0.0), 1.0)
                     ^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/58drm3jnmp1mkw1xvijdl4rkwclblaz8-python3-3.12.4-env/lib/python3.12/site-packages/numba/core/dispatcher.py", line 423, in _compile_for_args
    error_rewrite(e, 'typing')
  File "/nix/store/58drm3jnmp1mkw1xvijdl4rkwclblaz8-python3-3.12.4-env/lib/python3.12/site-packages/numba/core/dispatcher.py", line 364, in error_rewrite
    raise e.with_traceback(None)
numba.core.errors.TypingError: Failed in nopython mode pipeline (step: nopython frontend)
non-precise type pyobject
During: typing of argument at /nix/store/58drm3jnmp1mkw1xvijdl4rkwclblaz8-python3-3.12.4-env/lib/python3.12/site-packages/numba/tests/test_function_type.py (616)
File "../../nix/store/58drm3jnmp1mkw1xvijdl4rkwclblaz8-python3-3.12.4-env/lib/python3.12/site-packages/numba/tests/test_function_type.py", line 616:
        def myeval(f, x):
        ^
----------------------------------------------------------------------
Ran 10500 tests in 1300.432s
FAILED (errors=1, skipped=695, expected failures=22)
```
