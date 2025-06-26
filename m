From: "tcb678" <tcb678@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python313Packages.accelerate: failure on darwin
Date: Thu, 26 Jun 2025 23:07:23 +0000
Message-ID: <420372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/420372
X-GitHub-Login: tcb678
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

tests fail on darwin; possibly a torch error but nix-shell -p python313Packages.torch works

### Steps to reproduce

`nix-shell -p python313Packages.accelerate`

### Expected behaviour

nix-shell should instantiate with this package

### Screenshots

_No response_

### Relevant log output
```console
tests/tp/test_tp.py s                                                    [100%]

=================================== FAILURES ===================================
________ RegionalCompilationTester.test_regional_compilation_cold_start ________

self = <tests.test_compile.RegionalCompilationTester testMethod=test_regional_compilation_cold_start>

    @require_non_cpu
    @require_huggingface_suite
    def test_regional_compilation_cold_start(self):
        model, input_ids = self._get_model_and_inputs()
    
        regional_compilation_model = compile_regions(model)
        regional_compilation_cold_start = (
            Timer(stmt=COMPILE_STMT, globals={"model": regional_compilation_model, "input_ids": input_ids})
>           .timeit(COMPILE_ITERS)
            .median
        )

tests/test_compile.py:84: 
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 
/nix/store/bjy6ax4pygbyd2p60lpc04yzpnimd91x-python3.13-torch-2.7.1/lib/python3.13/site-packages/torch/utils/benchmark/utils/timer.py:278: in timeit
    self._timeit(number=max(int(number // 100), 2))
/nix/store/bjy6ax4pygbyd2p60lpc04yzpnimd91x-python3.13-torch-2.7.1/lib/python3.13/site-packages/torch/utils/benchmark/utils/timer.py:268: in _timeit
    return max(self._timer.timeit(number), 1e-9)
/nix/store/j1spz18w5a10r9nj4wpkyh0cx730rs4z-python3-3.13.4/lib/python3.13/timeit.py:180: in timeit
    timing = self.inner(it, self.timer)
<timeit-src>:6: in inner
    ???
/nix/store/bjy6ax4pygbyd2p60lpc04yzpnimd91x-python3.13-torch-2.7.1/lib/python3.13/site-packages/torch/nn/modules/module.py:1751: in _wrapped_call_impl
    return self._call_impl(*args, **kwargs)
/nix/store/bjy6ax4pygbyd2p60lpc04yzpnimd91x-python3.13-torch-2.7.1/lib/python3.13/site-packages/torch/nn/modules/module.py:1762: in _call_impl
    return forward_call(*args, **kwargs)
/nix/store/lw78f26z7gz4fsf8sqkwzv4w2dbirah4-python3.13-transformers-4.52.4/lib/python3.13/site-packages/transformers/models/gpt2/modeling_gpt2.py:1210: in forward
    transformer_outputs = self.transformer(
/nix/store/bjy6ax4pygbyd2p60lpc04yzpnimd91x-python3.13-torch-2.7.1/lib/python3.13/site-packages/torch/nn/modules/module.py:1751: in _wrapped_call_impl
    return self._call_impl(*args, **kwargs)
/nix/store/bjy6ax4pygbyd2p60lpc04yzpnimd91x-python3.13-torch-2.7.1/lib/python3.13/site-packages/torch/nn/modules/module.py:1762: in _call_impl
    return forward_call(*args, **kwargs)
/nix/store/lw78f26z7gz4fsf8sqkwzv4w2dbirah4-python3.13-transformers-4.52.4/lib/python3.13/site-packages/transformers/models/gpt2/modeling_gpt2.py:939: in forward
    outputs = block(
/nix/store/bjy6ax4pygbyd2p60lpc04yzpnimd91x-python3.13-torch-2.7.1/lib/python3.13/site-packages/torch/nn/modules/module.py:1751: in _wrapped_call_impl
    return self._call_impl(*args, **kwargs)
/nix/store/bjy6ax4pygbyd2p60lpc04yzpnimd91x-python3.13-torch-2.7.1/lib/python3.13/site-packages/torch/nn/modules/module.py:1762: in _call_impl
    return forward_call(*args, **kwargs)
/nix/store/bjy6ax4pygbyd2p60lpc04yzpnimd91x-python3.13-torch-2.7.1/lib/python3.13/site-packages/torch/_dynamo/eval_frame.py:663: in _fn
    raise e.remove_dynamo_frames() from None  # see TORCHDYNAMO_VERBOSE=1
/nix/store/bjy6ax4pygbyd2p60lpc04yzpnimd91x-python3.13-torch-2.7.1/lib/python3.13/site-packages/torch/_inductor/compile_fx.py:760: in _compile_fx_inner
    raise InductorError(e, currentframe()).with_traceback(
/nix/store/bjy6ax4pygbyd2p60lpc04yzpnimd91x-python3.13-torch-2.7.1/lib/python3.13/site-packages/torch/_inductor/compile_fx.py:745: in _compile_fx_inner
    mb_compiled_graph = fx_codegen_and_compile(
/nix/store/bjy6ax4pygbyd2p60lpc04yzpnimd91x-python3.13-torch-2.7.1/lib/python3.13/site-packages/torch/_inductor/compile_fx.py:1295: in fx_codegen_and_compile
    return scheme.codegen_and_compile(gm, example_inputs, inputs_to_check, graph_kwargs)
/nix/store/bjy6ax4pygbyd2p60lpc04yzpnimd91x-python3.13-torch-2.7.1/lib/python3.13/site-packages/torch/_inductor/compile_fx.py:1197: in codegen_and_compile
    compiled_fn = graph.compile_to_module().call
/nix/store/bjy6ax4pygbyd2p60lpc04yzpnimd91x-python3.13-torch-2.7.1/lib/python3.13/site-packages/torch/_inductor/graph.py:2083: in compile_to_module
    return self._compile_to_module()
/nix/store/bjy6ax4pygbyd2p60lpc04yzpnimd91x-python3.13-torch-2.7.1/lib/python3.13/site-packages/torch/_inductor/graph.py:2091: in _compile_to_module
    self.codegen_with_cpp_wrapper() if self.cpp_wrapper else self.codegen()
/nix/store/bjy6ax4pygbyd2p60lpc04yzpnimd91x-python3.13-torch-2.7.1/lib/python3.13/site-packages/torch/_inductor/graph.py:2002: in codegen
    self.scheduler.codegen()
/nix/store/bjy6ax4pygbyd2p60lpc04yzpnimd91x-python3.13-torch-2.7.1/lib/python3.13/site-packages/torch/_inductor/scheduler.py:4135: in codegen
    else self._codegen(self.nodes)
/nix/store/bjy6ax4pygbyd2p60lpc04yzpnimd91x-python3.13-torch-2.7.1/lib/python3.13/site-packages/torch/_inductor/scheduler.py:4264: in _codegen
    self.get_backend(device).codegen_node(node)
/nix/store/bjy6ax4pygbyd2p60lpc04yzpnimd91x-python3.13-torch-2.7.1/lib/python3.13/site-packages/torch/_inductor/codegen/simd.py:1320: in codegen_node
    return self.codegen_node_schedule(
/nix/store/bjy6ax4pygbyd2p60lpc04yzpnimd91x-python3.13-torch-2.7.1/lib/python3.13/site-packages/torch/_inductor/codegen/simd.py:1361: in codegen_node_schedule
    self.codegen_node_schedule_with_kernel(node_schedule, kernel)
/nix/store/bjy6ax4pygbyd2p60lpc04yzpnimd91x-python3.13-torch-2.7.1/lib/python3.13/site-packages/torch/_inductor/codegen/simd.py:1461: in codegen_node_schedule_with_kernel
    node.codegen(index_vars)
/nix/store/bjy6ax4pygbyd2p60lpc04yzpnimd91x-python3.13-torch-2.7.1/lib/python3.13/site-packages/torch/_inductor/scheduler.py:1202: in codegen
    self._body(*index_vars)
/nix/store/bjy6ax4pygbyd2p60lpc04yzpnimd91x-python3.13-torch-2.7.1/lib/python3.13/site-packages/torch/_inductor/loop_body.py:407: in __call__
    result = self.root_block()
/nix/store/bjy6ax4pygbyd2p60lpc04yzpnimd91x-python3.13-torch-2.7.1/lib/python3.13/site-packages/torch/_inductor/loop_body.py:476: in __call__
    return InterpreterShim(graph, submodules).run(V.get_ops_handler())
/nix/store/bjy6ax4pygbyd2p60lpc04yzpnimd91x-python3.13-torch-2.7.1/lib/python3.13/site-packages/torch/_inductor/loop_body.py:60: in run
    return super().run(*args, **kwargs)
/nix/store/bjy6ax4pygbyd2p60lpc04yzpnimd91x-python3.13-torch-2.7.1/lib/python3.13/site-packages/torch/fx/interpreter.py:171: in run
    self.env[node] = self.run_node(node)
/nix/store/bjy6ax4pygbyd2p60lpc04yzpnimd91x-python3.13-torch-2.7.1/lib/python3.13/site-packages/torch/_inductor/loop_body.py:56: in run_node
    return super().run_node(n)
/nix/store/bjy6ax4pygbyd2p60lpc04yzpnimd91x-python3.13-torch-2.7.1/lib/python3.13/site-packages/torch/fx/interpreter.py:240: in run_node
    return getattr(self, n.op)(n.target, args, kwargs)
/nix/store/bjy6ax4pygbyd2p60lpc04yzpnimd91x-python3.13-torch-2.7.1/lib/python3.13/site-packages/torch/fx/interpreter.py:344: in call_method
    return getattr(self_obj, target)(*args_tail, **kwargs)
/nix/store/bjy6ax4pygbyd2p60lpc04yzpnimd91x-python3.13-torch-2.7.1/lib/python3.13/site-packages/torch/_inductor/sizevars.py:913: in load
    return self._inner.load(name, self._simplify(index))
/nix/store/bjy6ax4pygbyd2p60lpc04yzpnimd91x-python3.13-torch-2.7.1/lib/python3.13/site-packages/torch/_inductor/codegen/common.py:2457: in load
    out = self.kernel.load(name, index)
/nix/store/bjy6ax4pygbyd2p60lpc04yzpnimd91x-python3.13-torch-2.7.1/lib/python3.13/site-packages/torch/_inductor/codegen/mps.py:406: in load
    index = self.prepare_indexing(index)
/nix/store/bjy6ax4pygbyd2p60lpc04yzpnimd91x-python3.13-torch-2.7.1/lib/python3.13/site-packages/torch/_inductor/codegen/simd.py:815: in prepare_indexing
    return self.codegen_indexing(simp_index)
/nix/store/bjy6ax4pygbyd2p60lpc04yzpnimd91x-python3.13-torch-2.7.1/lib/python3.13/site-packages/torch/_inductor/codegen/simd.py:843: in codegen_indexing
    self.range_tree_nodes[sym].codegen()  # type: ignore[index]
/nix/store/bjy6ax4pygbyd2p60lpc04yzpnimd91x-python3.13-torch-2.7.1/lib/python3.13/site-packages/torch/_inductor/codegen/simd.py:296: in _codegen
    V.kernel.codegen_iteration_ranges_entry(self)
/nix/store/bjy6ax4pygbyd2p60lpc04yzpnimd91x-python3.13-torch-2.7.1/lib/python3.13/site-packages/torch/_inductor/codegen/mps.py:550: in codegen_iteration_ranges_entry
    if not entry.is_reduction or not self.multistage_reduction:
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 

self = s1 > 1024

    def __bool__(self) -> bool:
>       raise TypeError(
            LazyExceptionMessage(
                lambda: f"cannot determine truth value of Relational: {self}"
            )
        )
E       torch._inductor.exc.InductorError: TypeError: cannot determine truth value of Relational: s1 > 1024
E       
E       Set TORCHDYNAMO_VERBOSE=1 for the internal stack trace (please do this especially if you're reporting a bug to PyTorch). For even more developer context, set TORCH_LOGS="+dynamo"

/nix/store/nd290d9gpvpar6zf5ndc05w4l97c692l-python3.13-sympy-1.14.0/lib/python3.13/site-packages/sympy/core/relational.py:519: InductorError
----------------------------- Captured stderr call -----------------------------
W0626 22:55:55.007000 98291 torch/_inductor/utils.py:1250] [1/0] Not enough SMs to use max_autotune_gemm mode
C0626 22:55:55.309000 98291 torch/_inductor/scheduler.py:1204] [1/0] Error in codegen for ComputedBuffer(name='buf10', layout=FixedLayout('mps:0', torch.float32, size=[s0, 12, s1, 1], stride=[12*s1, s1, 1, 1]), data=Reduction(
C0626 22:55:55.309000 98291 torch/_inductor/scheduler.py:1204] [1/0]   'mps',
C0626 22:55:55.309000 98291 torch/_inductor/scheduler.py:1204] [1/0]   torch.float32,
C0626 22:55:55.309000 98291 torch/_inductor/scheduler.py:1204] [1/0]   def inner_fn(index, rindex):
C0626 22:55:55.309000 98291 torch/_inductor/scheduler.py:1204] [1/0]       i0, i1, i2, _ = index
C0626 22:55:55.309000 98291 torch/_inductor/scheduler.py:1204] [1/0]       r0_0 = rindex
C0626 22:55:55.309000 98291 torch/_inductor/scheduler.py:1204] [1/0]       tmp0 = ops.load(buf9, r0_0 + i1 * s1**2 + i2 * s1 + 12 * i0 * s1**2)
C0626 22:55:55.309000 98291 torch/_inductor/scheduler.py:1204] [1/0]       tmp1 = ops.index_expr(r0_0, torch.int64)
C0626 22:55:55.309000 98291 torch/_inductor/scheduler.py:1204] [1/0]       tmp2 = ops.index_expr(i2, torch.int64)
C0626 22:55:55.309000 98291 torch/_inductor/scheduler.py:1204] [1/0]       tmp3 = tmp1 - tmp2
C0626 22:55:55.309000 98291 torch/_inductor/scheduler.py:1204] [1/0]       tmp4 = ops.constant(0, torch.int64)
C0626 22:55:55.309000 98291 torch/_inductor/scheduler.py:1204] [1/0]       tmp5 = tmp3 <= tmp4
C0626 22:55:55.309000 98291 torch/_inductor/scheduler.py:1204] [1/0]       tmp6 = ops.constant(True, torch.bool)
C0626 22:55:55.309000 98291 torch/_inductor/scheduler.py:1204] [1/0]       tmp7 = ops.logical_and(tmp5, tmp6)
C0626 22:55:55.309000 98291 torch/_inductor/scheduler.py:1204] [1/0]       tmp8 = ops.constant(0.0, torch.float32)
C0626 22:55:55.309000 98291 torch/_inductor/scheduler.py:1204] [1/0]       tmp9 = ops.constant(-inf, torch.float32)
C0626 22:55:55.309000 98291 torch/_inductor/scheduler.py:1204] [1/0]       tmp10 = ops.where(tmp7, tmp8, tmp9)
C0626 22:55:55.309000 98291 torch/_inductor/scheduler.py:1204] [1/0]       tmp11 = tmp0 + tmp10
C0626 22:55:55.309000 98291 torch/_inductor/scheduler.py:1204] [1/0]       return tmp11
C0626 22:55:55.309000 98291 torch/_inductor/scheduler.py:1204] [1/0]   ,
C0626 22:55:55.309000 98291 torch/_inductor/scheduler.py:1204] [1/0]   ranges=[s0, 12, s1, 1],
C0626 22:55:55.309000 98291 torch/_inductor/scheduler.py:1204] [1/0]   reduction_ranges=[s1],
C0626 22:55:55.309000 98291 torch/_inductor/scheduler.py:1204] [1/0]   reduction_type=max,
C0626 22:55:55.309000 98291 torch/_inductor/scheduler.py:1204] [1/0]   origin_node=amax,
C0626 22:55:55.309000 98291 torch/_inductor/scheduler.py:1204] [1/0]   origins=OrderedSet([amax, add_134, where, full_default_2, ful...
C0626 22:55:55.309000 98291 torch/_inductor/scheduler.py:1204] [1/0] ))
____ RegionalCompilationTester.test_regional_compilation_inference_speedup _____

self = <tests.test_compile.RegionalCompilationTester testMethod=test_regional_compilation_inference_speedup>

    @require_non_cpu
    @require_huggingface_suite
    def test_regional_compilation_inference_speedup(self):
        model, input_ids = self._get_model_and_inputs()
    
        baseline_inference_latency = (
            Timer(stmt=INFRENCE_STMT, globals={"model": model, "input_ids": input_ids}).timeit(INFERENCE_ITERS).median
        )
    
        regional_compilation_model = compile_regions(model)
        regional_compilation_inference_latency = (
            Timer(stmt=INFRENCE_STMT, globals={"model": regional_compilation_model, "input_ids": input_ids})
>           .timeit(INFERENCE_ITERS)
            .median
        )

tests/test_compile.py:115: 
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 
/nix/store/bjy6ax4pygbyd2p60lpc04yzpnimd91x-python3.13-torch-2.7.1/lib/python3.13/site-packages/torch/utils/benchmark/utils/timer.py:278: in timeit
    self._timeit(number=max(int(number // 100), 2))
/nix/store/bjy6ax4pygbyd2p60lpc04yzpnimd91x-python3.13-torch-2.7.1/lib/python3.13/site-packages/torch/utils/benchmark/utils/timer.py:268: in _timeit
    return max(self._timer.timeit(number), 1e-9)
/nix/store/j1spz18w5a10r9nj4wpkyh0cx730rs4z-python3-3.13.4/lib/python3.13/timeit.py:180: in timeit
    timing = self.inner(it, self.timer)
<timeit-src>:6: in inner
    ???
/nix/store/bjy6ax4pygbyd2p60lpc04yzpnimd91x-python3.13-torch-2.7.1/lib/python3.13/site-packages/torch/nn/modules/module.py:1751: in _wrapped_call_impl
    return self._call_impl(*args, **kwargs)
/nix/store/bjy6ax4pygbyd2p60lpc04yzpnimd91x-python3.13-torch-2.7.1/lib/python3.13/site-packages/torch/nn/modules/module.py:1762: in _call_impl
    return forward_call(*args, **kwargs)
/nix/store/lw78f26z7gz4fsf8sqkwzv4w2dbirah4-python3.13-transformers-4.52.4/lib/python3.13/site-packages/transformers/models/gpt2/modeling_gpt2.py:1210: in forward
    transformer_outputs = self.transformer(
/nix/store/bjy6ax4pygbyd2p60lpc04yzpnimd91x-python3.13-torch-2.7.1/lib/python3.13/site-packages/torch/nn/modules/module.py:1751: in _wrapped_call_impl
    return self._call_impl(*args, **kwargs)
/nix/store/bjy6ax4pygbyd2p60lpc04yzpnimd91x-python3.13-torch-2.7.1/lib/python3.13/site-packages/torch/nn/modules/module.py:1762: in _call_impl
    return forward_call(*args, **kwargs)
/nix/store/lw78f26z7gz4fsf8sqkwzv4w2dbirah4-python3.13-transformers-4.52.4/lib/python3.13/site-packages/transformers/models/gpt2/modeling_gpt2.py:939: in forward
    outputs = block(
/nix/store/bjy6ax4pygbyd2p60lpc04yzpnimd91x-python3.13-torch-2.7.1/lib/python3.13/site-packages/torch/nn/modules/module.py:1751: in _wrapped_call_impl
    return self._call_impl(*args, **kwargs)
/nix/store/bjy6ax4pygbyd2p60lpc04yzpnimd91x-python3.13-torch-2.7.1/lib/python3.13/site-packages/torch/nn/modules/module.py:1762: in _call_impl
    return forward_call(*args, **kwargs)
/nix/store/bjy6ax4pygbyd2p60lpc04yzpnimd91x-python3.13-torch-2.7.1/lib/python3.13/site-packages/torch/_dynamo/eval_frame.py:663: in _fn
    raise e.remove_dynamo_frames() from None  # see TORCHDYNAMO_VERBOSE=1
/nix/store/bjy6ax4pygbyd2p60lpc04yzpnimd91x-python3.13-torch-2.7.1/lib/python3.13/site-packages/torch/_inductor/compile_fx.py:760: in _compile_fx_inner
    raise InductorError(e, currentframe()).with_traceback(
/nix/store/bjy6ax4pygbyd2p60lpc04yzpnimd91x-python3.13-torch-2.7.1/lib/python3.13/site-packages/torch/_inductor/compile_fx.py:745: in _compile_fx_inner
    mb_compiled_graph = fx_codegen_and_compile(
/nix/store/bjy6ax4pygbyd2p60lpc04yzpnimd91x-python3.13-torch-2.7.1/lib/python3.13/site-packages/torch/_inductor/compile_fx.py:1295: in fx_codegen_and_compile
    return scheme.codegen_and_compile(gm, example_inputs, inputs_to_check, graph_kwargs)
/nix/store/bjy6ax4pygbyd2p60lpc04yzpnimd91x-python3.13-torch-2.7.1/lib/python3.13/site-packages/torch/_inductor/compile_fx.py:1197: in codegen_and_compile
    compiled_fn = graph.compile_to_module().call
/nix/store/bjy6ax4pygbyd2p60lpc04yzpnimd91x-python3.13-torch-2.7.1/lib/python3.13/site-packages/torch/_inductor/graph.py:2083: in compile_to_module
    return self._compile_to_module()
/nix/store/bjy6ax4pygbyd2p60lpc04yzpnimd91x-python3.13-torch-2.7.1/lib/python3.13/site-packages/torch/_inductor/graph.py:2091: in _compile_to_module
    self.codegen_with_cpp_wrapper() if self.cpp_wrapper else self.codegen()
/nix/store/bjy6ax4pygbyd2p60lpc04yzpnimd91x-python3.13-torch-2.7.1/lib/python3.13/site-packages/torch/_inductor/graph.py:2002: in codegen
    self.scheduler.codegen()
/nix/store/bjy6ax4pygbyd2p60lpc04yzpnimd91x-python3.13-torch-2.7.1/lib/python3.13/site-packages/torch/_inductor/scheduler.py:4135: in codegen
    else self._codegen(self.nodes)
/nix/store/bjy6ax4pygbyd2p60lpc04yzpnimd91x-python3.13-torch-2.7.1/lib/python3.13/site-packages/torch/_inductor/scheduler.py:4264: in _codegen
    self.get_backend(device).codegen_node(node)
/nix/store/bjy6ax4pygbyd2p60lpc04yzpnimd91x-python3.13-torch-2.7.1/lib/python3.13/site-packages/torch/_inductor/codegen/simd.py:1320: in codegen_node
    return self.codegen_node_schedule(
/nix/store/bjy6ax4pygbyd2p60lpc04yzpnimd91x-python3.13-torch-2.7.1/lib/python3.13/site-packages/torch/_inductor/codegen/simd.py:1361: in codegen_node_schedule
    self.codegen_node_schedule_with_kernel(node_schedule, kernel)
/nix/store/bjy6ax4pygbyd2p60lpc04yzpnimd91x-python3.13-torch-2.7.1/lib/python3.13/site-packages/torch/_inductor/codegen/simd.py:1461: in codegen_node_schedule_with_kernel
    node.codegen(index_vars)
/nix/store/bjy6ax4pygbyd2p60lpc04yzpnimd91x-python3.13-torch-2.7.1/lib/python3.13/site-packages/torch/_inductor/scheduler.py:1202: in codegen
    self._body(*index_vars)
/nix/store/bjy6ax4pygbyd2p60lpc04yzpnimd91x-python3.13-torch-2.7.1/lib/python3.13/site-packages/torch/_inductor/loop_body.py:407: in __call__
    result = self.root_block()
/nix/store/bjy6ax4pygbyd2p60lpc04yzpnimd91x-python3.13-torch-2.7.1/lib/python3.13/site-packages/torch/_inductor/loop_body.py:476: in __call__
    return InterpreterShim(graph, submodules).run(V.get_ops_handler())
/nix/store/bjy6ax4pygbyd2p60lpc04yzpnimd91x-python3.13-torch-2.7.1/lib/python3.13/site-packages/torch/_inductor/loop_body.py:60: in run
    return super().run(*args, **kwargs)
/nix/store/bjy6ax4pygbyd2p60lpc04yzpnimd91x-python3.13-torch-2.7.1/lib/python3.13/site-packages/torch/fx/interpreter.py:171: in run
    self.env[node] = self.run_node(node)
/nix/store/bjy6ax4pygbyd2p60lpc04yzpnimd91x-python3.13-torch-2.7.1/lib/python3.13/site-packages/torch/_inductor/loop_body.py:56: in run_node
    return super().run_node(n)
/nix/store/bjy6ax4pygbyd2p60lpc04yzpnimd91x-python3.13-torch-2.7.1/lib/python3.13/site-packages/torch/fx/interpreter.py:240: in run_node
    return getattr(self, n.op)(n.target, args, kwargs)
/nix/store/bjy6ax4pygbyd2p60lpc04yzpnimd91x-python3.13-torch-2.7.1/lib/python3.13/site-packages/torch/fx/interpreter.py:344: in call_method
    return getattr(self_obj, target)(*args_tail, **kwargs)
/nix/store/bjy6ax4pygbyd2p60lpc04yzpnimd91x-python3.13-torch-2.7.1/lib/python3.13/site-packages/torch/_inductor/sizevars.py:913: in load
    return self._inner.load(name, self._simplify(index))
/nix/store/bjy6ax4pygbyd2p60lpc04yzpnimd91x-python3.13-torch-2.7.1/lib/python3.13/site-packages/torch/_inductor/codegen/common.py:2457: in load
    out = self.kernel.load(name, index)
/nix/store/bjy6ax4pygbyd2p60lpc04yzpnimd91x-python3.13-torch-2.7.1/lib/python3.13/site-packages/torch/_inductor/codegen/mps.py:406: in load
    index = self.prepare_indexing(index)
/nix/store/bjy6ax4pygbyd2p60lpc04yzpnimd91x-python3.13-torch-2.7.1/lib/python3.13/site-packages/torch/_inductor/codegen/simd.py:815: in prepare_indexing
    return self.codegen_indexing(simp_index)
/nix/store/bjy6ax4pygbyd2p60lpc04yzpnimd91x-python3.13-torch-2.7.1/lib/python3.13/site-packages/torch/_inductor/codegen/simd.py:843: in codegen_indexing
    self.range_tree_nodes[sym].codegen()  # type: ignore[index]
/nix/store/bjy6ax4pygbyd2p60lpc04yzpnimd91x-python3.13-torch-2.7.1/lib/python3.13/site-packages/torch/_inductor/codegen/simd.py:296: in _codegen
    V.kernel.codegen_iteration_ranges_entry(self)
/nix/store/bjy6ax4pygbyd2p60lpc04yzpnimd91x-python3.13-torch-2.7.1/lib/python3.13/site-packages/torch/_inductor/codegen/mps.py:550: in codegen_iteration_ranges_entry
    if not entry.is_reduction or not self.multistage_reduction:
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 

self = s1 > 1024

    def __bool__(self) -> bool:
>       raise TypeError(
            LazyExceptionMessage(
                lambda: f"cannot determine truth value of Relational: {self}"
            )
        )
E       torch._inductor.exc.InductorError: TypeError: cannot determine truth value of Relational: s1 > 1024
E       
E       Set TORCHDYNAMO_VERBOSE=1 for the internal stack trace (please do this especially if you're reporting a bug to PyTorch). For even more developer context, set TORCH_LOGS="+dynamo"

/nix/store/nd290d9gpvpar6zf5ndc05w4l97c692l-python3.13-sympy-1.14.0/lib/python3.13/site-packages/sympy/core/relational.py:519: InductorError
----------------------------- Captured stderr call -----------------------------
C0626 22:55:58.690000 98291 torch/_inductor/scheduler.py:1204] [1/1] Error in codegen for ComputedBuffer(name='buf10', layout=FixedLayout('mps:0', torch.float32, size=[s0, 12, s1, 1], stride=[12*s1, s1, 1, 1]), data=Reduction(
C0626 22:55:58.690000 98291 torch/_inductor/scheduler.py:1204] [1/1]   'mps',
C0626 22:55:58.690000 98291 torch/_inductor/scheduler.py:1204] [1/1]   torch.float32,
C0626 22:55:58.690000 98291 torch/_inductor/scheduler.py:1204] [1/1]   def inner_fn(index, rindex):
C0626 22:55:58.690000 98291 torch/_inductor/scheduler.py:1204] [1/1]       i0, i1, i2, _ = index
C0626 22:55:58.690000 98291 torch/_inductor/scheduler.py:1204] [1/1]       r0_0 = rindex
C0626 22:55:58.690000 98291 torch/_inductor/scheduler.py:1204] [1/1]       tmp0 = ops.load(buf9, r0_0 + i1 * s1**2 + i2 * s1 + 12 * i0 * s1**2)
C0626 22:55:58.690000 98291 torch/_inductor/scheduler.py:1204] [1/1]       tmp1 = ops.index_expr(r0_0, torch.int64)
C0626 22:55:58.690000 98291 torch/_inductor/scheduler.py:1204] [1/1]       tmp2 = ops.index_expr(i2, torch.int64)
C0626 22:55:58.690000 98291 torch/_inductor/scheduler.py:1204] [1/1]       tmp3 = tmp1 - tmp2
C0626 22:55:58.690000 98291 torch/_inductor/scheduler.py:1204] [1/1]       tmp4 = ops.constant(0, torch.int64)
C0626 22:55:58.690000 98291 torch/_inductor/scheduler.py:1204] [1/1]       tmp5 = tmp3 <= tmp4
C0626 22:55:58.690000 98291 torch/_inductor/scheduler.py:1204] [1/1]       tmp6 = ops.constant(True, torch.bool)
C0626 22:55:58.690000 98291 torch/_inductor/scheduler.py:1204] [1/1]       tmp7 = ops.logical_and(tmp5, tmp6)
C0626 22:55:58.690000 98291 torch/_inductor/scheduler.py:1204] [1/1]       tmp8 = ops.constant(0.0, torch.float32)
C0626 22:55:58.690000 98291 torch/_inductor/scheduler.py:1204] [1/1]       tmp9 = ops.constant(-inf, torch.float32)
C0626 22:55:58.690000 98291 torch/_inductor/scheduler.py:1204] [1/1]       tmp10 = ops.where(tmp7, tmp8, tmp9)
C0626 22:55:58.690000 98291 torch/_inductor/scheduler.py:1204] [1/1]       tmp11 = tmp0 + tmp10
C0626 22:55:58.690000 98291 torch/_inductor/scheduler.py:1204] [1/1]       return tmp11
C0626 22:55:58.690000 98291 torch/_inductor/scheduler.py:1204] [1/1]   ,
C0626 22:55:58.690000 98291 torch/_inductor/scheduler.py:1204] [1/1]   ranges=[s0, 12, s1, 1],
C0626 22:55:58.690000 98291 torch/_inductor/scheduler.py:1204] [1/1]   reduction_ranges=[s1],
C0626 22:55:58.690000 98291 torch/_inductor/scheduler.py:1204] [1/1]   reduction_type=max,
C0626 22:55:58.690000 98291 torch/_inductor/scheduler.py:1204] [1/1]   origin_node=amax,
C0626 22:55:58.690000 98291 torch/_inductor/scheduler.py:1204] [1/1]   origins=OrderedSet([amax, add_134, where, full_default_2, ful...
C0626 22:55:58.690000 98291 torch/_inductor/scheduler.py:1204] [1/1] ))
=============================== warnings summary ===============================
../../../../nix/store/c8mw4nkwnzi1m6d40gyi94h343451khc-python3.13-accelerate-1.7.0/lib/python3.13/site-packages/accelerate/test_utils/testing.py:573
../../../../nix/store/c8mw4nkwnzi1m6d40gyi94h343451khc-python3.13-accelerate-1.7.0/lib/python3.13/site-packages/accelerate/test_utils/testing.py:573
  /nix/store/c8mw4nkwnzi1m6d40gyi94h343451khc-python3.13-accelerate-1.7.0/lib/python3.13/site-packages/accelerate/test_utils/testing.py:573: PytestUnknownMarkWarning: Unknown pytest.mark.order - is this a typo?  You can register custom marks to avoid this warning - for details, see https://docs.pytest.org/en/stable/how-to/mark.html
    return pytest.mark.order(1)(test_case)

tests/test_compile.py::RegionalCompilationTester::test_regional_compilation_cold_start
  /nix/store/bjy6ax4pygbyd2p60lpc04yzpnimd91x-python3.13-torch-2.7.1/lib/python3.13/site-packages/torch/_inductor/codegen/mps.py:721: UserWarning: torch.compile for Metal is an early protoype and might not work as expected. For details see https://github.com/pytorch/pytorch/issues/150121
    _warn_prototype()

tests/test_utils.py::UtilsTester::test_honor_type
  /nix/store/c8mw4nkwnzi1m6d40gyi94h343451khc-python3.13-accelerate-1.7.0/lib/python3.13/site-packages/accelerate/utils/operations.py:126: UserWarning: To copy construct from a tensor, it is recommended to use sourceTensor.detach().clone() or sourceTensor.detach().clone().requires_grad_(True), rather than torch.tensor(sourceTensor).
    return func(data, *args, **kwargs)

tests/test_utils.py::UtilsTester::test_pad_across_processes
  /nix/store/bjy6ax4pygbyd2p60lpc04yzpnimd91x-python3.13-torch-2.7.1/lib/python3.13/site-packages/torch/nested/__init__.py:250: UserWarning: The PyTorch API of nested tensors is in prototype stage and will change in the near future. We recommend specifying layout=torch.jagged when constructing a nested tensor, as this layout receives active development, has better operator coverage, and works with torch.compile. (Triggered internally at /tmp/nix-build-python3.13-torch-2.7.1.drv-0/pytorch/aten/src/ATen/NestedTensorImpl.cpp:182.)
    return _nested.nested_tensor(

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_compile.py::RegionalCompilationTester::test_regional_compilation_cold_start - torch._inductor.exc.InductorError: TypeError: cannot determine truth value of Relational: s1 > 1024

Set TORCHDYNAMO_VERBOSE=1 for the internal stack trace (please do this especially if you're reporting a bug to PyTorch). For even more developer context, set TORCH_LOGS="+dynamo"
FAILED tests/test_compile.py::RegionalCompilationTester::test_regional_compilation_inference_speedup - torch._inductor.exc.InductorError: TypeError: cannot determine truth value of Relational: s1 > 1024

Set TORCHDYNAMO_VERBOSE=1 for the internal stack trace (please do this especially if you're reporting a bug to PyTorch). For even more developer context, set TORCH_LOGS="+dynamo"
==== 2 failed, 189 passed, 144 skipped, 96 deselected, 5 warnings in 19.24s ====
error: builder for '/nix/store/jyyczzxhrzc72jr3cck5sphlbqrs64qa-python3.13-accelerate-1.7.0.drv' failed with exit code 1;
       last 25 log lines:
       > ../../../../nix/store/c8mw4nkwnzi1m6d40gyi94h343451khc-python3.13-accelerate-1.7.0/lib/python3.13/site-packages/accelerate/test_utils/testing.py:573
       >   /nix/store/c8mw4nkwnzi1m6d40gyi94h343451khc-python3.13-accelerate-1.7.0/lib/python3.13/site-packages/accelerate/test_utils/testing.py:573: PytestUnknownMarkWarning: Unknown pytest.mark.order - is this a typo?  You can register custom marks to avoid this warning - for details, see https://docs.pytest.org/en/stable/how-to/mark.html
       >     return pytest.mark.order(1)(test_case)
       >
       > tests/test_compile.py::RegionalCompilationTester::test_regional_compilation_cold_start
       >   /nix/store/bjy6ax4pygbyd2p60lpc04yzpnimd91x-python3.13-torch-2.7.1/lib/python3.13/site-packages/torch/_inductor/codegen/mps.py:721: UserWarning: torch.compile for Metal is an early protoype and might not work as expected. For details see https://github.com/pytorch/pytorch/issues/150121
       >     _warn_prototype()
       >
       > tests/test_utils.py::UtilsTester::test_honor_type
       >   /nix/store/c8mw4nkwnzi1m6d40gyi94h343451khc-python3.13-accelerate-1.7.0/lib/python3.13/site-packages/accelerate/utils/operations.py:126: UserWarning: To copy construct from a tensor, it is recommended to use sourceTensor.detach().clone() or sourceTensor.detach().clone().requires_grad_(True), rather than torch.tensor(sourceTensor).
       >     return func(data, *args, **kwargs)
       >
       > tests/test_utils.py::UtilsTester::test_pad_across_processes
       >   /nix/store/bjy6ax4pygbyd2p60lpc04yzpnimd91x-python3.13-torch-2.7.1/lib/python3.13/site-packages/torch/nested/__init__.py:250: UserWarning: The PyTorch API of nested tensors is in prototype stage and will change in the near future. We recommend specifying layout=torch.jagged when constructing a nested tensor, as this layout receives active development, has better operator coverage, and works with torch.compile. (Triggered internally at /tmp/nix-build-python3.13-torch-2.7.1.drv-0/pytorch/aten/src/ATen/NestedTensorImpl.cpp:182.)
       >     return _nested.nested_tensor(
       >
       > -- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
       > =========================== short test summary info ============================
       > FAILED tests/test_compile.py::RegionalCompilationTester::test_regional_compilation_cold_start - torch._inductor.exc.InductorError: TypeError: cannot determine truth value of Relational: s1 > 1024
       >
       > Set TORCHDYNAMO_VERBOSE=1 for the internal stack trace (please do this especially if you're reporting a bug to PyTorch). For even more developer context, set TORCH_LOGS="+dynamo"
       > FAILED tests/test_compile.py::RegionalCompilationTester::test_regional_compilation_inference_speedup - torch._inductor.exc.InductorError: TypeError: cannot determine truth value of Relational: s1 > 1024
       >
       > Set TORCHDYNAMO_VERBOSE=1 for the internal stack trace (please do this especially if you're reporting a bug to PyTorch). For even more developer context, set TORCH_LOGS="+dynamo"
       > ==== 2 failed, 189 passed, 144 skipped, 96 deselected, 5 warnings in 19.24s ====
       For full logs, run:
         nix log /nix/store/jyyczzxhrzc72jr3cck5sphlbqrs64qa-python3.13-accelerate-1.7.0.drv
```
### Additional context

_No response_

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.5.0, macOS 15.5`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.25.3`
 - nixpkgs: `/nix/store/gi1bdb5fzaqn0qhhhqwr3v46p6zndvsh-source`

### Are you using nix-darwin?

Yes, I am using nix-darwin.

### Notify maintainers

@bcdarwin

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+darwin%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/420372
