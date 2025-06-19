From: "chrisportela" <chrisportela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vllm: cannot serve models using CUDA + NVIDIA 5090
Date: Thu, 19 Jun 2025 07:18:38 +0000
Message-ID: <406675.c2987000853@nixpkgs.nixlore.dev>
In-Reply-To: <406675@nixpkgs.nixlore.dev>
References: <406675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/406675#issuecomment-2987000853
X-GitHub-Login: chrisportela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good news is it seems to compile, but I got some kind of timeout running the vllm tests. I'll investigate more tomorrow.

Log of Error
```
================== 1 passed, 32 warnings in 137.21s (0:02:17) ==================
[29/36] /nix/store/wgc1m8mqg7b35xwkrxag8c50mxxlrbly-gcc-wrapper-14.3.0/bin/g++ -DINCLUDE_ALIGN -DINCLUDE_RIR -DUSE_C10D_GLOO -DUSE_C10D_NCCL -DUSE_CUDA -DUSE_DISTRIBUTED -DUSE_RPC -DUSE_TENSORPIPE -Dlibtorchaudio_EXPORTS -I/build/source/src -isystem /nix/store/whwkcji5f1801lx5fck3mc8hkr3iyrjn-python3.12-torch-2.7.1-dev/include/torch/csrc/api/include -Wall -D_GLIBCXX_USE_CXX11_ABI=1 -O3 -DNDEBUG -std=gnu++17 -fPIC -D_GLIBCXX_USE_CXX11_ABI=1 -fopenmp -MD -MT src/libtorchaudio/CMakeFiles/libtorchaudio.dir/lfilter.cpp.o -MF src/libtorchaudio/CMakeFiles/libtorchaudio.dir/lfilter.cpp.o.d -o src/libtorchaudio/CMakeFiles/libtorchaudio.dir/lfilter.cpp.o -c /build/source/src/libtorchaudio/lfilter.cpp
/build/source/csrc/kernels.cu(25): warning #177-D: variable "nf4_data" was declared but never referenced
  __attribute__((device)) static float nf4_data[16] = {-1.0, -0.6961928009986877, -0.5250730514526367, -0.39491748809814453, -0.28444138169288635, -0.18477343022823334, -0.09105003625154495, 0.0, 0.07958029955625534, 0.16093020141124725, 0.24611230194568634, 0.33791524171829224, 0.44070982933044434, 0.5626170039176941, 0.7229568362236023, 1.0};
                                       ^

Remark: The warnings can be suppressed with "-diag-suppress <warning-number>"

scripts/test_notebooks.py .F.                                            [100%]

=================================== FAILURES ===================================
_______________________________ test_notebook_3 ________________________________

self = <nbconvert.preprocessors.execute.ExecutePreprocessor object at 0x7ffff5ca4740>
msg_id = '476f2b1c-0fd306737d0380742f7c844f_267_9'
cell = {'cell_type': 'code', 'execution_count': 6, 'id': '3987bbbc-ccc2-4374-8979-fd3fb29c4910', 'metadata': {'execution': {'...it=1.)),\n    torch.jit.script(ResMLP_Blocks3(128, dim=128, layerscale_init=1.)),\n]:\n    %timeit -n 10 y = layer(x)'}
timeout = 120
task_poll_output_msg = <Task finished name='Task-258' coro=<NotebookClient._async_poll_output_msg() done, defined at /nix/store/s30adidp2aqr31j4ihb8dqw5p3rr4qja-python3.12-nbclient-0.10.2/lib/python3.12/site-packages/nbclient/client.py:808> result=None>
task_poll_kernel_alive = <Task cancelled name='Task-257' coro=<NotebookClient._async_poll_kernel_alive() done, defined at /nix/store/s30adidp2aqr31j4ihb8dqw5p3rr4qja-python3.12-nbclient-0.10.2/lib/python3.12/site-packages/nbclient/client.py:821>>

    async def _async_poll_for_reply(
        self,
        msg_id: str,
        cell: NotebookNode,
        timeout: int | None,
        task_poll_output_msg: asyncio.Future[t.Any],
        task_poll_kernel_alive: asyncio.Future[t.Any],
    ) -> dict[str, t.Any]:
        msg: dict[str, t.Any]
        assert self.kc is not None
        new_timeout: float | None = None
        if timeout is not None:
            deadline = monotonic() + timeout
            new_timeout = float(timeout)
        error_on_timeout_execute_reply = None
        while True:
            try:
                if error_on_timeout_execute_reply:
                    msg = error_on_timeout_execute_reply  # type:ignore[unreachable]
                    msg["parent_header"] = {"msg_id": msg_id}
                else:
>                   msg = await ensure_async(self.kc.shell_channel.get_msg(timeout=new_timeout))

/nix/store/s30adidp2aqr31j4ihb8dqw5p3rr4qja-python3.12-nbclient-0.10.2/lib/python3.12/site-packages/nbclient/client.py:782:
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
/nix/store/w69j8khmipx63m9zqqf3nx16bl6iw471-python3.12-jupyter-core-5.7.2/lib/python3.12/site-packages/jupyter_core/utils/__init__.py:198: in ensure_async
    result = await obj
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _

self = <jupyter_client.channels.AsyncZMQSocketChannel object at 0x7ffef0172150>
timeout = 120.0

    async def get_msg(  # type:ignore[override]
        self, timeout: t.Optional[float] = None
    ) -> t.Dict[str, t.Any]:
        """Gets a message if there is one that is ready."""
        assert self.socket is not None
        timeout_ms = None if timeout is None else int(timeout * 1000)  # seconds to ms
        ready = await self.socket.poll(timeout_ms)
        if ready:
            res = await self._recv()
            return res
        else:
>           raise Empty
E           _queue.Empty

/nix/store/dvymzbvaag0vxca357scfzawdd2ybin9-python3.12-jupyter-client-8.6.3/lib/python3.12/site-packages/jupyter_client/channels.py:313: Empty

During handling of the above exception, another exception occurred:

    def test_notebook_3():
        [notebook] = Path(__file__).parent.with_name("docs").glob("3-*.ipynb")
>       render_notebook(notebook, replacements={})

scripts/test_notebooks.py:62:
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
scripts/test_notebooks.py:37: in render_notebook
    ep.preprocess(nb, {"metadata": {"path": str(filename.parent.absolute())}})
/nix/store/sbvfqidv04lylkk039sqsf79g7cymkhd-python3.12-nbconvert-7.16.6/lib/python3.12/site-packages/nbconvert/preprocessors/execute.py:103: in preprocess
    self.preprocess_cell(cell, resources, index)
/nix/store/sbvfqidv04lylkk039sqsf79g7cymkhd-python3.12-nbconvert-7.16.6/lib/python3.12/site-packages/nbconvert/preprocessors/execute.py:124: in preprocess_cell
    cell = self.execute_cell(cell, index, store_history=True)
/nix/store/w69j8khmipx63m9zqqf3nx16bl6iw471-python3.12-jupyter-core-5.7.2/lib/python3.12/site-packages/jupyter_core/utils/__init__.py:165: in wrapped
    return loop.run_until_complete(inner)
/nix/store/89laaz8x9pdydxzz74p0vd8vdj0szqbq-python3-3.12.11/lib/python3.12/asyncio/base_events.py:691: in run_until_complete
    return future.result()
/nix/store/s30adidp2aqr31j4ihb8dqw5p3rr4qja-python3.12-nbclient-0.10.2/lib/python3.12/site-packages/nbclient/client.py:1005: in async_execute_cell
    exec_reply = await self.task_poll_for_reply
/nix/store/s30adidp2aqr31j4ihb8dqw5p3rr4qja-python3.12-nbclient-0.10.2/lib/python3.12/site-packages/nbclient/client.py:806: in _async_poll_for_reply
    error_on_timeout_execute_reply = await self._async_handle_timeout(timeout, cell)
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _

self = <nbconvert.preprocessors.execute.ExecutePreprocessor object at 0x7ffff5ca4740>
timeout = 120
cell = {'cell_type': 'code', 'execution_count': 6, 'id': '3987bbbc-ccc2-4374-8979-fd3fb29c4910', 'metadata': {'execution': {'...it=1.)),\n    torch.jit.script(ResMLP_Blocks3(128, dim=128, layerscale_init=1.)),\n]:\n    %timeit -n 10 y = layer(x)'}

    async def _async_handle_timeout(
        self, timeout: int, cell: NotebookNode | None = None
    ) -> None | dict[str, t.Any]:
        self.log.error("Timeout waiting for execute reply (%is)." % timeout)
        if self.interrupt_on_timeout:
            self.log.error("Interrupting kernel")
            assert self.km is not None
            await ensure_async(self.km.interrupt_kernel())
            if self.error_on_timeout:
                execute_reply = {"content": {**self.error_on_timeout, "status": "error"}}
                return execute_reply
            return None
        else:
            assert cell is not None
>           raise CellTimeoutError.error_from_timeout_and_cell(
                "Cell execution timed out", timeout, cell
            )
E           nbclient.exceptions.CellTimeoutError: A cell timed out while it was being executed, after 120 seconds.
E           The message was: Cell execution timed out.
E           Here is a preview of the cell contents:
E           -------------------
E           ['x = torch.zeros([32, 128, 128])', 'for layer in [', '    ResMLP_Blocks(128, dim=128, layerscale_init=1.),', '    ResMLP_Blocks2(128, dim=128, layerscale_init=1.),', '    ResMLP_Blocks3(128, dim=128, layerscale_init=1.),']
E           ...
E           ['    torch.jit.script(ResMLP_Blocks(128, dim=128, layerscale_init=1.)),', '    torch.jit.script(ResMLP_Blocks2(128, dim=128, layerscale_init=1.)),', '    torch.jit.script(ResMLP_Blocks3(128, dim=128, layerscale_init=1.)),', ']:', '    %timeit -n 10 y = layer(x)']
E           -------------------

/nix/store/s30adidp2aqr31j4ihb8dqw5p3rr4qja-python3.12-nbclient-0.10.2/lib/python3.12/site-packages/nbclient/client.py:856: CellTimeoutError
------------------------------ Captured log call -------------------------------
ERROR    traitlets:client.py:845 Timeout waiting for execute reply (120s).
=============================== warnings summary ===============================
../../nix/store/dvymzbvaag0vxca357scfzawdd2ybin9-python3.12-jupyter-client-8.6.3/lib/python3.12/site-packages/jupyter_client/connect.py:22
  /nix/store/dvymzbvaag0vxca357scfzawdd2ybin9-python3.12-jupyter-client-8.6.3/lib/python3.12/site-packages/jupyter_client/connect.py:22: DeprecationWarning: Jupyter is migrating its paths to use standard platformdirs
  given by the platformdirs library.  To remove this warning and
  see the appropriate new directories, set the environment variable
  `JUPYTER_PLATFORM_DIRS=1` and then run `jupyter --paths`.
  The use of platformdirs will be the default in `jupyter_core` v6
    from jupyter_core.paths import jupyter_data_dir, jupyter_runtime_dir, secure_write

einops/tests/test_other.py::testmod
  /nix/store/hi0fwvwyq6www4m7vapi1va765wbkkaw-python3.12-pytest-8.3.5/lib/python3.12/site-packages/_pytest/python.py:163: PytestReturnNotNoneWarning: Expected None, but einops/tests/test_other.py::testmod returned TestResults(failed=0, attempted=0), which will be an error in a future version of pytest.  Did you mean to use `assert` instead of `return`?
    warnings.warn(

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
Finished executing pytestCheckPhase
pytestCheckPhase completed in 2 minutes 27 seconds
Running phase: pytestcachePhase
Running phase: pytestRemoveBytecodePhase
Successfully installed transformers-4.52.4-py3-none-any.whl
Finished executing pypaInstallPhase
installPhase completed in 40 seconds
Running phase: pythonOutputDistPhase
Executing pythonOutputDistPhase
Finished executing pythonOutputDistPhase
Running phase: fixupPhase
shrinking RPATHs of ELF executables and libraries in /nix/store/8bv4hcnq4rc7c9nsv4ndqkc6iabjh6jb-python3.12-transformers-4.52.4
=========================== short test summary info ============================
FAILED scripts/test_notebooks.py::test_notebook_3 - nbclient.exceptions.CellTimeoutError: A cell timed out while it was being executed, after 120 seconds.
The message was: Cell execution timed out.
Here is a preview of the cell contents:
-------------------
['x = torch.zeros([32, 128, 128])', 'for layer in [', '    ResMLP_Blocks(128, dim=128, layerscale_init=1.),', '    ResMLP_Blocks2(128, dim=128, layerscale_init=1.),', '    ResMLP_Blocks3(128, dim=128, layerscale_init=1.),']
...
['    torch.jit.script(ResMLP_Blocks(128, dim=128, layerscale_init=1.)),', '    torch.jit.script(ResMLP_Blocks2(128, dim=128, layerscale_init=1.)),', '    torch.jit.script(ResMLP_Blocks3(128, dim=128, layerscale_init=1.)),', ']:', '    %timeit -n 10 y = layer(x)']
-------------------
= 1 failed, 50 passed, 5 skipped, 2 deselected, 2 warnings in 162.31s (0:02:42) =
[16/155] /nix/store/ag5m6zib9gkhwag77qv37c2ws1096d8n-cuda_nvcc-12.8.93/bin/nvcc --generate-dependencies-with-compile --dependency-output /build/source/build/temp.linux-x86_64-cpython-312/build/source/csrc/generated/batch_paged_prefill_head_qk_128_head_vo_128_posenc_0_fp16qkred_0_mask_1_dtypeq_f16_dtypekv_e5m2_dtypeout_f16_idtype_i32.o.d -I/build/source/include -I/nix/store/71a6xa6vslckcy6nw4slqyxq2314sbcz-source/include -I/nix/store/71a6xa6vslckcy6nw4slqyxq2314sbcz-source/tools/util/include -I/nix/store/pcsswmjs1170p5sx868drp36lw8f8w83-python3.12-torch-2.7.1/lib/python3.12/site-packages/torch/include -I/nix/store/pcsswmjs1170p5sx868drp36lw8f8w83-python3.12-torch-2.7.1/lib/python3.12/site-packages/torch/include/torch/csrc/api/include -I/nix/store/ag5m6zib9gkhwag77qv37c2ws1096d8n-cuda_nvcc-12.8.93/include -I/nix/store/pcsswmjs1170p5sx868drp36lw8f8w83-python3.12-torch-2.7.1/lib/python3.12/site-packages/torch/include -I/nix/store/pcsswmjs1170p5sx868drp36lw8f8w83-python3.12-torch-2.7.1/lib/python3.12/site-packages/torch/include/torch/csrc/api/include -I/nix/store/ag5m6zib9gkhwag77qv37c2ws1096d8n-cuda_nvcc-12.8.93/include -I/nix/store/89laaz8x9pdydxzz74p0vd8vdj0szqbq-python3-3.12.11/include/python3.12 -c -c /build/source/csrc/generated/batch_paged_prefill_head_qk_128_head_vo_128_posenc_0_fp16qkred_0_mask_1_dtypeq_f16_dtypekv_e5m2_dtypeout_f16_idtype_i32.cu -o /build/source/build/temp.linux-x86_64-cpython-312/build/source/csrc/generated/batch_paged_prefill_head_qk_128_head_vo_128_posenc_0_fp16qkred_0_mask_1_dtypeq_f16_dtypekv_e5m2_dtypeout_f16_idtype_i32.o --expt-relaxed-constexpr -DFLASHINFER_ENABLE_F16 -DFLASHINFER_ENABLE_BF16 -DFLASHINFER_ENABLE_FP8_E4M3 -DFLASHINFER_ENABLE_FP8_E5M2 --compiler-options ''"'"'-fPIC'"'"'' -O3 -std=c++17 --threads=1 -Xfatbin -compress-all -use_fast_math -DNDEBUG -DPy_LIMITED_API=0x03080000 -DTORCH_API_INCLUDE_EXTENSION_H -DPy_LIMITED_API=0x03090000 -DTORCH_EXTENSION_NAME=flashinfer_kernels -D_GLIBCXX_USE_CXX11_ABI=1 -gencode=arch=compute_86,code=sm_86 -ccbin gcc
<command-line>: warning: "Py_LIMITED_API" redefined
<command-line>: note: this is the location of the previous definition
<command-line>: warning: "Py_LIMITED_API" redefined
<command-line>: note: this is the location of the previous definition
error: builder for '/nix/store/j3qxvd510q9dmkagfgxnc0yf3w0wky5q-python3.12-einops-0.8.1.drv' failed with exit code 1;
       last 25 log lines:
       > ERROR    traitlets:client.py:845 Timeout waiting for execute reply (120s).
       > =============================== warnings summary ===============================
       > ../../nix/store/dvymzbvaag0vxca357scfzawdd2ybin9-python3.12-jupyter-client-8.6.3/lib/python3.12/site-packages/jupyter_client/connect.py:22
       >   /nix/store/dvymzbvaag0vxca357scfzawdd2ybin9-python3.12-jupyter-client-8.6.3/lib/python3.12/site-packages/jupyter_client/connect.py:22: DeprecationWarning: Jupyter is migrating its paths to use standard platformdirs
       >   given by the platformdirs library.  To remove this warning and
       >   see the appropriate new directories, set the environment variable
       >   `JUPYTER_PLATFORM_DIRS=1` and then run `jupyter --paths`.
       >   The use of platformdirs will be the default in `jupyter_core` v6
       >     from jupyter_core.paths import jupyter_data_dir, jupyter_runtime_dir, secure_write
       >
       > einops/tests/test_other.py::testmod
       >   /nix/store/hi0fwvwyq6www4m7vapi1va765wbkkaw-python3.12-pytest-8.3.5/lib/python3.12/site-packages/_pytest/python.py:163: PytestReturnNotNoneWarning: Expected None, but einops/tests/test_other.py::testmod returned TestResults(failed=0, attempted=0), which will be an error in a future version of pytest.  Did you mean to use `assert` instead of `return`?
       >     warnings.warn(
       >
       > -- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
       > =========================== short test summary info ============================
       > FAILED scripts/test_notebooks.py::test_notebook_3 - nbclient.exceptions.CellTimeoutError: A cell timed out while it was being executed, after 120 seconds.
       > The message was: Cell execution timed out.
       > Here is a preview of the cell contents:
       > -------------------
       > ['x = torch.zeros([32, 128, 128])', 'for layer in [', '    ResMLP_Blocks(128, dim=128, layerscale_init=1.),', '    ResMLP_Blocks2(128, dim=128, layerscale_init=1.),', '    ResMLP_Blocks3(128, dim=128, layerscale_init=1.),']
       > ...
       > ['    torch.jit.script(ResMLP_Blocks(128, dim=128, layerscale_init=1.)),', '    torch.jit.script(ResMLP_Blocks2(128, dim=128, layerscale_init=1.)),', '    torch.jit.script(ResMLP_Blocks3(128, dim=128, layerscale_init=1.)),', ']:', '    %timeit -n 10 y = layer(x)']
       > -------------------
       > = 1 failed, 50 passed, 5 skipped, 2 deselected, 2 warnings in 162.31s (0:02:42) =
       For full logs, run:
         nix log /nix/store/j3qxvd510q9dmkagfgxnc0yf3w0wky5q-python3.12-einops-0.8.1.drv
error: 1 dependencies of derivation '/nix/store/230ils3q7j2a8892hrap58hw81399ny3-python3.12-vllm-0.9.1.drv' failed to build
on nixos in nixpkgs on  master [$]  took 2h22m42s
❯ nix-build --arg config '{ allowUnfree = true; cudaSupport = true; cudaCapabilities = [ "8.6" ]; cudaForwardCompat = false; }' -A python312Packages.vllm --cores 4 .
```
