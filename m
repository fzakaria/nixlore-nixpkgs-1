From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python312Packages.jax: 0.4.38 -> 0.5.0
Date: Sat, 18 Jan 2025 18:17:15 +0000
Message-ID: <374810.c2599816495@nixpkgs.nixlore.dev>
In-Reply-To: <374810@nixpkgs.nixlore.dev>
References: <374810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374810#issuecomment-2599816495
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Getting this failure on Darwin:
```
___________________ PJitErrorTest.testAxisResourcesMismatch ____________________
[gw1] darwin -- Python 3.11.11 /nix/store/6jhamnhxwqbvy5z1c26mg5klsxcl3b7c-python3-3.11.11/bin/python3.11

self = <pjit_test.PJitErrorTest testMethod=testAxisResourcesMismatch>

    @jtu.with_mesh([('x', 2)])
    def testAxisResourcesMismatch(self):
      x = jnp.ones([])
      p = [None, None, None]
    
      pjit(lambda x: x, (p,), p)([x, x, x])  # OK
    
      error = re.escape(
          "pjit in_shardings specification must be a tree prefix of the "
          "positional arguments tuple passed to the `pjit`-decorated function. "
          "In particular, pjit in_shardings must either be a None, a "
          "PartitionSpec, or a tuple of length equal to the number of positional "
          "arguments. But pjit in_shardings is the wrong length: got a "
          "tuple or list of length 3 for an args tuple of length 2.")
      with self.assertRaisesRegex(ValueError, error):
>       pjit(lambda x, y: x, p, p)(x, x)

tests/pjit_test.py:6308: 
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 
jax/_src/traceback_util.py:180: in reraise_with_filtered_traceback
    return fun(*args, **kwargs)
jax/_src/pjit.py:340: in cache_miss
    pgle_profiler) = _python_pjit_helper(fun, jit_info, *args, **kwargs)
jax/_src/pjit.py:180: in _python_pjit_helper
    p, args_flat = _infer_params(fun, jit_info, args, kwargs)
jax/_src/pjit.py:740: in _infer_params
    p, args_flat = _infer_params_impl(
jax/_src/pjit.py:618: in _infer_params_impl
    in_shardings_flat, in_layouts_flat = _process_in_axis_resources(
jax/_src/util.py:302: in wrapper
    return cached(config.trace_context() if trace_context_in_key else _ignore(),
jax/_src/util.py:296: in cached
    return f(*args, **kwargs)
jax/_src/pjit.py:1137: in _process_in_axis_resources
    in_shardings_flat = flatten_axis_resources(
jax/_src/pjit.py:1067: in flatten_axis_resources
    return tuple(flatten_axes(what, tree, shardings, tupled_args=tupled_args))
jax/_src/api_util.py:404: in flatten_axes
    tree_map(add_leaves, _replace_nones(proxy, axis_tree), dummy)
jax/_src/tree_util.py:357: in tree_map
    all_leaves = [leaves] + [treedef.flatten_up_to(r) for r in rest]
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 

>   all_leaves = [leaves] + [treedef.flatten_up_to(r) for r in rest]
E   SystemError: nanobind::detail::nb_func_error_except(): exception could not be translated!

jax/_src/tree_util.py:357: SystemError
=========================== short test summary info ============================
FAILED tests/pjit_test.py::PJitErrorTest::testAxisResourcesMismatch - SystemError: nanobind::detail::nb_func_error_except(): exception coul

```
There are already disabled tests for jax for the same error, so we should probably add this test case to the list for the platform.
