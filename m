From: "ferrine" <ferrine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.bitsandbytes: do not require cuda for non cuda build
Date: Tue, 15 Jul 2025 05:01:51 +0000
Message-ID: <424174.c3071956749@nixpkgs.nixlore.dev>
In-Reply-To: <424174@nixpkgs.nixlore.dev>
References: <424174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424174#issuecomment-3071956749
X-GitHub-Login: ferrine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 424174`
Commit: `313223a967f630dbe2962d86b3fb382ac631b03e`

---
### `aarch64-darwin`

  :x: 12 packages failed to build:

- python312Packages.mmcv
- python312Packages.mmcv.dist
- python312Packages.mmengine
- python312Packages.mmengine.dist
- python312Packages.torchao
- python312Packages.torchao.dist
- python313Packages.mmcv
- python313Packages.mmcv.dist
- python313Packages.mmengine
- python313Packages.mmengine.dist
- python313Packages.torchao
- python313Packages.torchao.dist

  :white_check_mark: 4 packages built:

- python312Packages.bitsandbytes
- python312Packages.bitsandbytes.dist
- python313Packages.bitsandbytes
- python313Packages.bitsandbytes.dist

---

Error logs: `aarch64-darwin`

python312Packages.mmengine
<pre>  /private/tmp/nix-build-python3.12-mmengine-0.10.7.drv-0/source/mmengine/visualization/visualizer.py:831: UserWarning: Warning: The polygon is out of bounds, the drawn polygon may not be in the image
    warnings.warn(

tests/test_visualizer/test_visualizer.py::TestVisualizer::test_draw_featmap
  /private/tmp/nix-build-python3.12-mmengine-0.10.7.drv-0/source/mmengine/visualization/visualizer.py:987: UserWarning: Since the spatial dimensions of overlaid_image: (3, 3) and featmap: torch.Size([4, 3]) are not same, the feature map will be interpolated. This may cause mismatch problems !
    warnings.warn(

tests/test_visualizer/test_visualizer.py::TestVisualizer::test_init
  /private/tmp/nix-build-python3.12-mmengine-0.10.7.drv-0/source/mmengine/utils/manager.py:113: UserWarning: <class 'mmengine.visualization.visualizer.Visualizer'> instance named of test_save_dir has been created, the method `get_instance` should not accept any other arguments
    warnings.warn(

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_runner/test_amp.py::TestAmp::test_autocast - AssertionError: torch.bfloat16 != torch.float32
FAILED tests/test_runner/test_runner.py::TestRunner::test_test - ValueError: User specified autocast device_type must be cuda or cpu, but got mps
FAILED tests/test_runner/test_runner.py::TestRunner::test_val - ValueError: User specified autocast device_type must be cuda or cpu, but got mps
FAILED tests/test_utils/test_dl_utils/test_setup_env.py::test_setup_multi_processes - assert 28 == 4
 +  where 28 = <built-in function getNumThreads>()
 +    where <built-in function getNumThreads> = cv2.getNumThreads
= 4 failed, 778 passed, 129 skipped, 96 deselected, 236 warnings in 216.00s (0:03:35) =</pre>

python312Packages.torchao
<pre>(3) install libomp via brew: `brew install libomp`;
(4) manually setup OpenMP and set the `OMP_PREFIX` environment variable to point to a path with `include/omp.h` under it.

Set TORCHDYNAMO_VERBOSE=1 for the internal stack trace (please do this especially if you're reporting a bug to PyTorch). For even more developer context, set TORCH_LOGS="+dynamo"

To execute this test, run the following from the base repo dir:
    python test/test_low_bit_optim.py TestOptim.test_optim_smoke_optim_name_AdamWFp8_bfloat16_device_cpu

This message can be suppressed by setting PYTORCH_PRINT_REPRO_ON_FAILURE=0
FAILED test/test_low_bit_optim.py::TestOptim::test_optim_smoke_optim_name_AdamWFp8_bfloat16_device_mps - torch._inductor.exc.InductorError: KeyError: torch.float8_e4m3fn

Set TORCHDYNAMO_VERBOSE=1 for the internal stack trace (please do this especially if you're reporting a bug to PyTorch). For even more developer context, set TORCH_LOGS="+dynamo"

To execute this test, run the following from the base repo dir:
    python test/test_low_bit_optim.py TestOptim.test_optim_smoke_optim_name_AdamWFp8_bfloat16_device_mps

This message can be suppressed by setting PYTORCH_PRINT_REPRO_ON_FAILURE=0
==== 64 failed, 566 passed, 2191 skipped, 187 warnings in 108.34s (0:01:48) ====</pre>

python313Packages.mmengine
<pre>  /private/tmp/nix-build-python3.13-mmengine-0.10.7.drv-0/source/mmengine/visualization/visualizer.py:831: UserWarning: Warning: The polygon is out of bounds, the drawn polygon may not be in the image
    warnings.warn(

tests/test_visualizer/test_visualizer.py::TestVisualizer::test_draw_featmap
  /private/tmp/nix-build-python3.13-mmengine-0.10.7.drv-0/source/mmengine/visualization/visualizer.py:987: UserWarning: Since the spatial dimensions of overlaid_image: (3, 3) and featmap: torch.Size([4, 3]) are not same, the feature map will be interpolated. This may cause mismatch problems !
    warnings.warn(

tests/test_visualizer/test_visualizer.py::TestVisualizer::test_init
  /private/tmp/nix-build-python3.13-mmengine-0.10.7.drv-0/source/mmengine/utils/manager.py:113: UserWarning: <class 'mmengine.visualization.visualizer.Visualizer'> instance named of test_save_dir has been created, the method `get_instance` should not accept any other arguments
    warnings.warn(

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_runner/test_amp.py::TestAmp::test_autocast - AssertionError: torch.bfloat16 != torch.float32
FAILED tests/test_runner/test_runner.py::TestRunner::test_test - ValueError: User specified autocast device_type must be cuda or cpu, but got mps
FAILED tests/test_runner/test_runner.py::TestRunner::test_val - ValueError: User specified autocast device_type must be cuda or cpu, but got mps
FAILED tests/test_utils/test_dl_utils/test_setup_env.py::test_setup_multi_processes - assert 28 == 4
 +  where 28 = <built-in function getNumThreads>()
 +    where <built-in function getNumThreads> = cv2.getNumThreads
= 4 failed, 778 passed, 129 skipped, 96 deselected, 237 warnings in 191.38s (0:03:11) =</pre>

python313Packages.torchao
<pre>/private/tmp/nix-build-python3.13-ao-0.11.0.drv-0/torchinductor__nixbld10/pi/cpicxudqmdsjh5cm4klbtbrvy2cxwr7whxl3md2zzdjdf3orvfdf.h:11:10: fatal error: 'omp.h' file not found
   11 | #include <omp.h>
      |          ^~~~~~~
1 error generated.

OpenMP support not found. Please try one of the following solutions:
(1) Set the `CXX` environment variable to a compiler other than Apple clang++/g++ that has builtin OpenMP support;
(2) install OpenMP via conda: `conda install llvm-openmp`;
(3) install libomp via brew: `brew install libomp`;
(4) manually setup OpenMP and set the `OMP_PREFIX` environment variable to point to a path with `include/omp.h` under it.

Set TORCHDYNAMO_VERBOSE=1 for the internal stack trace (please do this especially if you're reporting a bug to PyTorch). For even more developer context, set TORCH_LOGS="+dynamo"

To execute this test, run the following from the base repo dir:
    python test/dtypes/test_floatx.py TestFloatxTensorCoreAQTTensorImpl.test_to_scaled_tc_floatx_compile_ebits_3_mbits_2_device_cpu

This message can be suppressed by setting PYTORCH_PRINT_REPRO_ON_FAILURE=0
==== 64 failed, 566 passed, 2191 skipped, 187 warnings in 132.46s (0:02:12) ====</pre>
