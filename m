From: "pshirshov" <pshirshov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] rocmPackages: 6.0.2 -> 6.3.3, and various ROCm build fixes and new packages
Date: Sun, 02 Mar 2025 00:30:47 +0000
Message-ID: <367695.c2692488289@nixpkgs.nixlore.dev>
In-Reply-To: <367695@nixpkgs.nixlore.dev>
References: <367695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367695#issuecomment-2692488289
X-GitHub-Login: pshirshov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems like there is one more failure preventing me from building everything with rocmSupport=true:


```
       last 25 log lines:
       >   /nix/store/066ygcw7lcsddljxxdj6dnqcjhpixfna-python3.12-accelerate-1.3.0/lib/python3.12/site-packages/accelerate/test_utils/testing.py:592: DeprecationWarning: There is no current event loop
       >     loop = asyncio.get_event_loop()
       >
       > tests/test_cpu.py: 4 warnings
       > tests/test_grad_sync.py: 3 warnings
       > tests/test_scheduler.py: 20 warnings
       > tests/test_state_checkpointing.py: 192 warnings
       >   /nix/store/26yi95240650jxp5dj78xzch70i1kzlz-python3-3.12.9/lib/python3.12/multiprocessing/popen_fork.py:66: DeprecationWarning: This process (pid=622) is multi-threaded, use of fork() may lead to deadlocks in the child.
       >     self.pid = os.fork()
       >
       > tests/test_utils.py::UtilsTester::test_honor_type
       >   /nix/store/066ygcw7lcsddljxxdj6dnqcjhpixfna-python3.12-accelerate-1.3.0/lib/python3.12/site-packages/accelerate/utils/operations.py:126: UserWarning: To copy construct from a tensor, it is recommended to use sourceTensor.clone().detach() or sourceTensor.clone().detach().requires_grad_(True), rather than torch.tensor(sourceTensor).
       >     return func(data, *args, **kwargs)
       >
       > tests/test_utils.py::UtilsTester::test_pad_across_processes
       >   /nix/store/r86936fdc8jv4xbl1a6yc3klc5nk4d4h-python3.12-torch-2.5.1/lib/python3.12/site-packages/torch/nested/__init__.py:226: UserWarning: The PyTorch API of nested tensors is in prototype stage and will change in the near future. (Triggered internally at /build/pytorch/aten/src/ATen/NestedTensorImpl.cpp:178.)
       >     return _nested.nested_tensor(
       >
       > -- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
       > =========================== short test summary info ============================
       > FAILED tests/test_accelerator.py::AcceleratorTester::test_can_unwrap_distributed_compiled_model_keep_torch_compile - TypeError: must be called with a dataclass type or instance
       > FAILED tests/test_accelerator.py::AcceleratorTester::test_can_unwrap_distributed_compiled_model_remove_torch_compile - TypeError: must be called with a dataclass type or instance
       > FAILED tests/test_utils.py::UtilsTester::test_convert_to_fp32 - torch._dynamo.exc.BackendCompilerFailed: backend='inductor' raised:
       > FAILED tests/test_utils.py::UtilsTester::test_send_to_device_compiles - torch._dynamo.exc.BackendCompilerFailed: backend='inductor' raised:
       > = 4 failed, 191 passed, 191 skipped, 32 deselected, 234 warnings in 71.70s (0:01:11) =
       For full logs, run 'nix log /nix/store/s6x981lj6lrz9aww1gfs7d0frgar0vmv-python3.12-accelerate-1.3.0.drv'.
```
