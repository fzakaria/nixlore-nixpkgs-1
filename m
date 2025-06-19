From: "chrisportela" <chrisportela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python312Packages.einops: (check) notebook.py test failed from timeout
Date: Thu, 19 Jun 2025 19:27:59 +0000
Message-ID: <418240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/418240
X-GitHub-Login: chrisportela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

When testing a new build of `vllm`[^pr], builds failed because of an error running tests for `einops`

[^pr]: https://github.com/NixOS/nixpkgs/issues/406675#issuecomment-2988956297

### Steps to reproduce

Unclear, but running the following is fine
```
nix-build --arg config '{ allowUnfree = true; cudaSupport = true; cudaCapabilities = [ "8.6" ]; cudaForwardCompat = false; }' -A python312Packages.einops --cores 4 .
```
Building `vllm` causes the error to happen
```
nix-build --arg config '{ allowUnfree = true; cudaSupport = true; cudaCapabilities = [ "8.6" ]; cudaForwardCompat = false; }' -A python312Packages.vllm--cores 4 .
```
I am using nixpkgs @ d9387e7cbe8758047fe017be333cc0c65d07a799

### Expected behaviour

Checks should pass

### Screenshots

_No response_

### Relevant log output
```console
Sourcing python-remove-tests-dir-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing python-remove-bin-bytecode-hook.sh
Sourcing pypa-build-hook
Using pypaBuildPhase
Sourcing python-runtime-deps-check-hook
Using pythonRuntimeDepsCheckHook
Sourcing pypa-install-hook
Using pypaInstallPhase
Sourcing python-imports-check-hook.sh
Using pythonImportsCheckPhase
Sourcing python-namespaces-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing pytest-check-hook
Using pytestCheckPhase
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/2vq9s3k8lsfplisylnnrqfcflwpn39hi-source
source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file "source/scripts/test_notebooks.py"
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
no configure script, doing nothing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
[1m* Getting build dependencies for wheel...[0m
[1m* Building wheel...[0m
[1m[92mSuccessfully built [4meinops-0.8.1-py3-none-any.whl[0m[1m[92m[0m
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { "action": "setPhase", "phase": "pythonRuntimeDepsCheckHook" }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for einops-0.8.1-py3-none-any.whl
Finished executing pythonRuntimeDepsCheck
Running phase: installPhase
@nix { "action": "setPhase", "phase": "installPhase" }
Executing pypaInstallPhase
Successfully installed einops-0.8.1-py3-none-any.whl
Finished executing pypaInstallPhase
Running phase: pythonOutputDistPhase
@nix { "action": "setPhase", "phase": "pythonOutputDistPhase" }
Executing pythonOutputDistPhase
Finished executing pythonOutputDistPhase
Running phase: fixupPhase
@nix { "action": "setPhase", "phase": "fixupPhase" }
shrinking RPATHs of ELF executables and libraries in /nix/store/bja5yjq0ywvwqkfg16r46gb2rjl3w052-python3.12-einops-0.8.1
checking for references to /build/ in /nix/store/bja5yjq0ywvwqkfg16r46gb2rjl3w052-python3.12-einops-0.8.1...
patching script interpreter paths in /nix/store/bja5yjq0ywvwqkfg16r46gb2rjl3w052-python3.12-einops-0.8.1
stripping (with command strip and flags -S -p) in  /nix/store/bja5yjq0ywvwqkfg16r46gb2rjl3w052-python3.12-einops-0.8.1/lib
shrinking RPATHs of ELF executables and libraries in /nix/store/i8z17f3f26s5547i21dynbpw2xyrbj63-python3.12-einops-0.8.1-dist
checking for references to /build/ in /nix/store/i8z17f3f26s5547i21dynbpw2xyrbj63-python3.12-einops-0.8.1-dist...
patching script interpreter paths in /nix/store/i8z17f3f26s5547i21dynbpw2xyrbj63-python3.12-einops-0.8.1-dist
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
@nix { "action": "setPhase", "phase": "installCheckPhase" }
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
@nix { "action": "setPhase", "phase": "pythonCatchConflictsPhase" }
Running phase: pythonRemoveBinBytecodePhase
@nix { "action": "setPhase", "phase": "pythonRemoveBinBytecodePhase" }
Running phase: pythonImportsCheckPhase
@nix { "action": "setPhase", "phase": "pythonImportsCheckPhase" }
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: einops
Running phase: pytestCheckPhase
@nix { "action": "setPhase", "phase": "pytestCheckPhase" }
Executing pytestCheckPhase
pytest flags: -m pytest --ignore-glob=einops/tests/test_layers.py -k not\ \(test_all_notebooks\)\ and\ not\ \(test_dl_notebook_with_all_backends\)\ and\ not\ \(test_backends_installed\)\ and\ not\ \(test_notebook_2_with_all_backends\)
[1m============================= test session starts ==============================[0m
platform linux -- Python 3.12.11, pytest-8.3.5, pluggy-1.6.0
rootdir: /build/source
configfile: pyproject.toml
plugins: anyio-4.9.0, hypothesis-6.131.17
[1mcollecting ... [0m[1m
collecting 58 items                                                            [0m[1m
collected 58 items / 2 deselected / 56 selected                                [0m

einops/tests/test_einsum.py [32m.[0m[32m.[0m[32m.[0m[32m.[0m[33m                                         [  7%][0m
einops/tests/test_examples.py [32m.[0m[33ms[0m[33m                                         [ 10%][0m
einops/tests/test_ops.py [32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[33ms[0m[32m.[0m[33m                        [ 53%][0m
einops/tests/test_other.py [32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[33ms[0m[33ms[0m[32m.[0m[33ms[0m[33m                               [ 80%][0m
einops/tests/test_packing.py [32m.[0m[32m.[0m[32m.[0m[32m.[0m[33m                                        [ 87%][0m
einops/tests/test_parsing.py [32m.[0m[32m.[0m[32m.[0m[32m.[0m[33m                                        [ 94%][0m
scripts/test_notebooks.py [32m.[0m[31mF[0m[32m.[0m[31m                                            [100%][0m

=================================== FAILURES ===================================
[31m[1m_______________________________ test_notebook_3 ________________________________[0m

self = <nbconvert.preprocessors.execute.ExecutePreprocessor object at 0x7ffff65236e0>
msg_id = 'fb811fa6-accd5dc8062e8d646852c673_267_8'
cell = {'cell_type': 'code', 'execution_count': 6, 'id': '3987bbbc-ccc2-4374-8979-fd3fb29c4910', 'metadata': {'execution': {'...it=1.)),\n    torch.jit.script(ResMLP_Blocks3(128, dim=128, layerscale_init=1.)),\n]:\n    %timeit -n 10 y = layer(x)'}
timeout = 120
task_poll_output_msg = <Task finished name='Task-258' coro=<NotebookClient._async_poll_output_msg() done, defined at /nix/store/s30adidp2aqr31j4ihb8dqw5p3rr4qja-python3.12-nbclient-0.10.2/lib/python3.12/site-packages/nbclient/client.py:808> result=None>
task_poll_kernel_alive = <Task cancelled name='Task-257' coro=<NotebookClient._async_poll_kernel_alive() done, defined at /nix/store/s30adidp2aqr31j4ihb8dqw5p3rr4qja-python3.12-nbclient-0.10.2/lib/python3.12/site-packages/nbclient/client.py:821>>

    [0m[94masync[39;49;00m [94mdef[39;49;00m[90m [39;49;00m[92m_async_poll_for_reply[39;49;00m([90m[39;49;00m
        [96mself[39;49;00m,[90m[39;49;00m
        msg_id: [96mstr[39;49;00m,[90m[39;49;00m
        cell: NotebookNode,[90m[39;49;00m
        timeout: [96mint[39;49;00m | [94mNone[39;49;00m,[90m[39;49;00m
        task_poll_output_msg: asyncio.Future[t.Any],[90m[39;49;00m
        task_poll_kernel_alive: asyncio.Future[t.Any],[90m[39;49;00m
    ) -> [96mdict[39;49;00m[[96mstr[39;49;00m, t.Any]:[90m[39;49;00m
        msg: [96mdict[39;49;00m[[96mstr[39;49;00m, t.Any][90m[39;49;00m
        [94massert[39;49;00m [96mself[39;49;00m.kc [95mis[39;49;00m [95mnot[39;49;00m [94mNone[39;49;00m[90m[39;49;00m
        new_timeout: [96mfloat[39;49;00m | [94mNone[39;49;00m = [94mNone[39;49;00m[90m[39;49;00m
        [94mif[39;49;00m timeout [95mis[39;49;00m [95mnot[39;49;00m [94mNone[39;49;00m:[90m[39;49;00m
            deadline = monotonic() + timeout[90m[39;49;00m
            new_timeout = [96mfloat[39;49;00m(timeout)[90m[39;49;00m
        error_on_timeout_execute_reply = [94mNone[39;49;00m[90m[39;49;00m
        [94mwhile[39;49;00m [94mTrue[39;49;00m:[90m[39;49;00m
            [94mtry[39;49;00m:[90m[39;49;00m
                [94mif[39;49;00m error_on_timeout_execute_reply:[90m[39;49;00m
                    msg = error_on_timeout_execute_reply  [90m# type:ignore[unreachable][39;49;00m[90m[39;49;00m
                    msg[[33m"[39;49;00m[33mparent_header[39;49;00m[33m"[39;49;00m] = {[33m"[39;49;00m[33mmsg_id[39;49;00m[33m"[39;49;00m: msg_id}[90m[39;49;00m
                [94melse[39;49;00m:[90m[39;49;00m
>                   msg = [94mawait[39;49;00m ensure_async([96mself[39;49;00m.kc.shell_channel.get_msg(timeout=new_timeout))[90m[39;49;00m

[1m[31m/nix/store/s30adidp2aqr31j4ihb8dqw5p3rr4qja-python3.12-nbclient-0.10.2/lib/python3.12/site-packages/nbclient/client.py[0m:782: 
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 
[1m[31m/nix/store/w69j8khmipx63m9zqqf3nx16bl6iw471-python3.12-jupyter-core-5.7.2/lib/python3.12/site-packages/jupyter_core/utils/__init__.py[0m:198: in ensure_async
    [0mresult = [94mawait[39;49;00m obj[90m[39;49;00m
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 

self = <jupyter_client.channels.AsyncZMQSocketChannel object at 0x7ffef0172780>
timeout = 120.0

    [0m[94masync[39;49;00m [94mdef[39;49;00m[90m [39;49;00m[92mget_msg[39;49;00m(  [90m# type:ignore[override][39;49;00m[90m[39;49;00m
        [96mself[39;49;00m, timeout: t.Optional[[96mfloat[39;49;00m] = [94mNone[39;49;00m[90m[39;49;00m
    ) -> t.Dict[[96mstr[39;49;00m, t.Any]:[90m[39;49;00m
    [90m    [39;49;00m[33m"""Gets a message if there is one that is ready."""[39;49;00m[90m[39;49;00m
        [94massert[39;49;00m [96mself[39;49;00m.socket [95mis[39;49;00m [95mnot[39;49;00m [94mNone[39;49;00m[90m[39;49;00m
        timeout_ms = [94mNone[39;49;00m [94mif[39;49;00m timeout [95mis[39;49;00m [94mNone[39;49;00m [94melse[39;49;00m [96mint[39;49;00m(timeout * [94m1000[39;49;00m)  [90m# seconds to ms[39;49;00m[90m[39;49;00m
        ready = [94mawait[39;49;00m [96mself[39;49;00m.socket.poll(timeout_ms)[90m[39;49;00m
        [94mif[39;49;00m ready:[90m[39;49;00m
            res = [94mawait[39;49;00m [96mself[39;49;00m._recv()[90m[39;49;00m
            [94mreturn[39;49;00m res[90m[39;49;00m
        [94melse[39;49;00m:[90m[39;49;00m
>           [94mraise[39;49;00m Empty[90m[39;49;00m
[1m[31mE           _queue.Empty[0m

[1m[31m/nix/store/dvymzbvaag0vxca357scfzawdd2ybin9-python3.12-jupyter-client-8.6.3/lib/python3.12/site-packages/jupyter_client/channels.py[0m:313: Empty

[33mDuring handling of the above exception, another exception occurred:[0m

    [0m[94mdef[39;49;00m[90m [39;49;00m[92mtest_notebook_3[39;49;00m():[90m[39;49;00m
        [notebook] = Path([91m__file__[39;49;00m).parent.with_name([33m"[39;49;00m[33mdocs[39;49;00m[33m"[39;49;00m).glob([33m"[39;49;00m[33m3-*.ipynb[39;49;00m[33m"[39;49;00m)[90m[39;49;00m
>       render_notebook(notebook, replacements={})[90m[39;49;00m

[1m[31mscripts/test_notebooks.py[0m:62: 
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 
[1m[31mscripts/test_notebooks.py[0m:37: in render_notebook
    [0mep.preprocess(nb, {[33m"[39;49;00m[33mmetadata[39;49;00m[33m"[39;49;00m: {[33m"[39;49;00m[33mpath[39;49;00m[33m"[39;49;00m: [96mstr[39;49;00m(filename.parent.absolute())}})[90m[39;49;00m
[1m[31m/nix/store/sbvfqidv04lylkk039sqsf79g7cymkhd-python3.12-nbconvert-7.16.6/lib/python3.12/site-packages/nbconvert/preprocessors/execute.py[0m:103: in preprocess
    [0m[96mself[39;49;00m.preprocess_cell(cell, resources, index)[90m[39;49;00m
[1m[31m/nix/store/sbvfqidv04lylkk039sqsf79g7cymkhd-python3.12-nbconvert-7.16.6/lib/python3.12/site-packages/nbconvert/preprocessors/execute.py[0m:124: in preprocess_cell
    [0mcell = [96mself[39;49;00m.execute_cell(cell, index, store_history=[94mTrue[39;49;00m)[90m[39;49;00m
[1m[31m/nix/store/w69j8khmipx63m9zqqf3nx16bl6iw471-python3.12-jupyter-core-5.7.2/lib/python3.12/site-packages/jupyter_core/utils/__init__.py[0m:165: in wrapped
    [0m[94mreturn[39;49;00m loop.run_until_complete(inner)[90m[39;49;00m
[1m[31m/nix/store/89laaz8x9pdydxzz74p0vd8vdj0szqbq-python3-3.12.11/lib/python3.12/asyncio/base_events.py[0m:691: in run_until_complete
    [0m[94mreturn[39;49;00m future.result()[90m[39;49;00m
[1m[31m/nix/store/s30adidp2aqr31j4ihb8dqw5p3rr4qja-python3.12-nbclient-0.10.2/lib/python3.12/site-packages/nbclient/client.py[0m:1005: in async_execute_cell
    [0mexec_reply = [94mawait[39;49;00m [96mself[39;49;00m.task_poll_for_reply[90m[39;49;00m
[1m[31m/nix/store/s30adidp2aqr31j4ihb8dqw5p3rr4qja-python3.12-nbclient-0.10.2/lib/python3.12/site-packages/nbclient/client.py[0m:806: in _async_poll_for_reply
    [0merror_on_timeout_execute_reply = [94mawait[39;49;00m [96mself[39;49;00m._async_handle_timeout(timeout, cell)[90m[39;49;00m
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 

self = <nbconvert.preprocessors.execute.ExecutePreprocessor object at 0x7ffff65236e0>
timeout = 120
cell = {'cell_type': 'code', 'execution_count': 6, 'id': '3987bbbc-ccc2-4374-8979-fd3fb29c4910', 'metadata': {'execution': {'...it=1.)),\n    torch.jit.script(ResMLP_Blocks3(128, dim=128, layerscale_init=1.)),\n]:\n    %timeit -n 10 y = layer(x)'}

    [0m[94masync[39;49;00m [94mdef[39;49;00m[90m [39;49;00m[92m_async_handle_timeout[39;49;00m([90m[39;49;00m
        [96mself[39;49;00m, timeout: [96mint[39;49;00m, cell: NotebookNode | [94mNone[39;49;00m = [94mNone[39;49;00m[90m[39;49;00m
    ) -> [94mNone[39;49;00m | [96mdict[39;49;00m[[96mstr[39;49;00m, t.Any]:[90m[39;49;00m
        [96mself[39;49;00m.log.error([33m"[39;49;00m[33mTimeout waiting for execute reply ([39;49;00m[33m%i[39;49;00m[33ms).[39;49;00m[33m"[39;49;00m % timeout)[90m[39;49;00m
        [94mif[39;49;00m [96mself[39;49;00m.interrupt_on_timeout:[90m[39;49;00m
            [96mself[39;49;00m.log.error([33m"[39;49;00m[33mInterrupting kernel[39;49;00m[33m"[39;49;00m)[90m[39;49;00m
            [94massert[39;49;00m [96mself[39;49;00m.km [95mis[39;49;00m [95mnot[39;49;00m [94mNone[39;49;00m[90m[39;49;00m
            [94mawait[39;49;00m ensure_async([96mself[39;49;00m.km.interrupt_kernel())[90m[39;49;00m
            [94mif[39;49;00m [96mself[39;49;00m.error_on_timeout:[90m[39;49;00m
                execute_reply = {[33m"[39;49;00m[33mcontent[39;49;00m[33m"[39;49;00m: {**[96mself[39;49;00m.error_on_timeout, [33m"[39;49;00m[33mstatus[39;49;00m[33m"[39;49;00m: [33m"[39;49;00m[33merror[39;49;00m[33m"[39;49;00m}}[90m[39;49;00m
                [94mreturn[39;49;00m execute_reply[90m[39;49;00m
            [94mreturn[39;49;00m [94mNone[39;49;00m[90m[39;49;00m
        [94melse[39;49;00m:[90m[39;49;00m
            [94massert[39;49;00m cell [95mis[39;49;00m [95mnot[39;49;00m [94mNone[39;49;00m[90m[39;49;00m
>           [94mraise[39;49;00m CellTimeoutError.error_from_timeout_and_cell([90m[39;49;00m
                [33m"[39;49;00m[33mCell execution timed out[39;49;00m[33m"[39;49;00m, timeout, cell[90m[39;49;00m
            )[90m[39;49;00m
[1m[31mE           nbclient.exceptions.CellTimeoutError: A cell timed out while it was being executed, after 120 seconds.[0m
[1m[31mE           The message was: Cell execution timed out.[0m
[1m[31mE           Here is a preview of the cell contents:[0m
[1m[31mE           -------------------[0m
[1m[31mE           ['x = torch.zeros([32, 128, 128])', 'for layer in [', '    ResMLP_Blocks(128, dim=128, layerscale_init=1.),', '    ResMLP_Blocks2(128, dim=128, layerscale_init=1.),', '    ResMLP_Blocks3(128, dim=128, layerscale_init=1.),'][0m
[1m[31mE           ...[0m
[1m[31mE           ['    torch.jit.script(ResMLP_Blocks(128, dim=128, layerscale_init=1.)),', '    torch.jit.script(ResMLP_Blocks2(128, dim=128, layerscale_init=1.)),', '    torch.jit.script(ResMLP_Blocks3(128, dim=128, layerscale_init=1.)),', ']:', '    %timeit -n 10 y = layer(x)'][0m
[1m[31mE           -------------------[0m

[1m[31m/nix/store/s30adidp2aqr31j4ihb8dqw5p3rr4qja-python3.12-nbclient-0.10.2/lib/python3.12/site-packages/nbclient/client.py[0m:856: CellTimeoutError
------------------------------ Captured log call -------------------------------
[31m[1mERROR   [0m traitlets:client.py:845 Timeout waiting for execute reply (120s).
[33m=============================== warnings summary ===============================[0m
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
[36m[1m=========================== short test summary info ============================[0m
[31mFAILED[0m scripts/test_notebooks.py::[1mtest_notebook_3[0m - nbclient.exceptions.CellTimeoutError: A cell timed out while it was being executed, after 120 seconds.
The message was: Cell execution timed out.
Here is a preview of the cell contents:
-------------------
['x = torch.zeros([32, 128, 128])', 'for layer in [', '    ResMLP_Blocks(128, dim=128, layerscale_init=1.),', '    ResMLP_Blocks2(128, dim=128, layerscale_init=1.),', '    ResMLP_Blocks3(128, dim=128, layerscale_init=1.),']
...
['    torch.jit.script(ResMLP_Blocks(128, dim=128, layerscale_init=1.)),', '    torch.jit.script(ResMLP_Blocks2(128, dim=128, layerscale_init=1.)),', '    torch.jit.script(ResMLP_Blocks3(128, dim=128, layerscale_init=1.)),', ']:', '    %timeit -n 10 y = layer(x)']
-------------------
[31m= [31m[1m1 failed[0m, [32m50 passed[0m, [33m5 skipped[0m, [33m2 deselected[0m, [33m2 warnings[0m[31m in 146.10s (0:02:26)[0m[31m =[0m
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.167.4-microsoft-standard-WSL2, NixOS, 25.11 (Xantusia), 25.11pre811950.3e3afe5174c5`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - channels(root): `"nixos, nixos-24_11-24.11, nixos-unstable, nixos-wsl"`
 - nixpkgs: `/nix/store/0z9blgwvfcxlb3n62kgwb9kaza3qmz3s-nixos/nixos`

### Notify maintainers

@yl3dy

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/418240
