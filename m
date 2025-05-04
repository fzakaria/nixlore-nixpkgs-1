From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python312Packages.constantdict: init at 2025.1.1; python312Packages.codepy: 2019.1 -> 2025.1; python312Packages.loopy: 2024.1 -> 2025.1
Date: Sun, 04 May 2025 10:22:29 +0000
Message-ID: <403091.c2849129805@nixpkgs.nixlore.dev>
In-Reply-To: <403091@nixpkgs.nixlore.dev>
References: <403091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403091#issuecomment-2849129805
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I didn't have the time to go through all the tests, but among those that I checked, these tests failed:
```
    "test_convolution"
    "test_stencil"
    "test_lbm"
    "test_fd_1d"
    "test_register_knl"
    "test_slices_with_negative_step"
    "test_packing_unpacking"
    "test_empty_sub_array_refs"
    "test_array_inputs_to_callee_kernels"
    "test_stride_depending_on_args"
    "test_argument_matching_for_inplace_update"
    "test_non_zero_start_in_subarray_ref"
    "test_callees_with_gbarriers_are_inlined"
    "test_inlining_with_indirections"
    "test_inlining_with_callee_domain_param"
    "test_valueargs_being_mapped_in_inling"
    "test_unused_hw_axes_in_callee"
    "test_kc_with_floor_div_in_expr"
```
There are much more failing tests.

For the record, this is the error I'm getting:
```
test/test_callables.py::test_non1_step_slices[<context factory for <pyopencl.Device 'cpu-znver4-Intel(R) Core(TM) i7-6700K CPU @ 4.00GHz' on 'Portable Computing Language'>>-True-5] Fatal Python error: Illegal instruction

Thread 0x00007ffff7e9c740 (most recent call first):
  File "/nix/store/qdsgkrzcjflkm9nswzlmzds6s08l2s85-python3.13-pyopencl-2025.1/lib/python3.13/site-packages/pyopencl/__init__.py", line 2033 in enqueue_copy
  File "/nix/store/qdsgkrzcjflkm9nswzlmzds6s08l2s85-python3.13-pyopencl-2025.1/lib/python3.13/site-packages/pyopencl/array.py", line 812 in _get
  File "/nix/store/qdsgkrzcjflkm9nswzlmzds6s08l2s85-python3.13-pyopencl-2025.1/lib/python3.13/site-packages/pyopencl/array.py", line 853 in get
  File "/build/source/test/test_callables.py", line 948 in test_non1_step_slices
...
...
```
If I try outside of the build environment,
`<context factory for <pyopencl.Device 'NVIDIA GeForce GTX 1070' on 'NVIDIA CUDA'>>`
is used instead of
`<context factory for <pyopencl.Device 'cpu-znver4-Intel(R) Core(TM) i7-6700K CPU @ 4.00GHz' on 'Portable Computing Language'>`
