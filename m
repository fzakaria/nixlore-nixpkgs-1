From: "ferrine" <ferrine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.bitsandbytes: do not require cuda for non cuda build
Date: Tue, 15 Jul 2025 07:45:05 +0000
Message-ID: <424174.c3072473028@nixpkgs.nixlore.dev>
In-Reply-To: <424174@nixpkgs.nixlore.dev>
References: <424174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424174#issuecomment-3072473028
X-GitHub-Login: ferrine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 424174`
Commit: `313223a967f630dbe2962d86b3fb382ac631b03e`

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- python312Packages.torchao
- python312Packages.torchao.dist
- python313Packages.mmcv
- python313Packages.mmcv.dist

  :white_check_mark: 18 packages built:

- python312Packages.bitsandbytes
- python312Packages.bitsandbytes.dist
- python312Packages.kserve
- python312Packages.kserve.dist
- python312Packages.mmcv
- python312Packages.mmcv.dist
- python312Packages.mmengine
- python312Packages.mmengine.dist
- python312Packages.unsloth
- python312Packages.unsloth.dist
- vllm (python312Packages.vllm)
- vllm.dist (python312Packages.vllm.dist)
- python313Packages.bitsandbytes
- python313Packages.bitsandbytes.dist
- python313Packages.mmengine
- python313Packages.mmengine.dist
- python313Packages.torchao
- python313Packages.torchao.dist

---

Error logs: `x86_64-linux`

python312Packages.torchao
<pre>    warnings.warn(

test/quantization/pt2e/test_quantize_pt2e_qat.py::TestQuantizePT2EQAT_ConvBn2d::test_qat_conv_bn_fusion_no_conv_bias
test/quantization/pt2e/test_quantize_pt2e_qat.py::TestQuantizePT2EQAT_ConvBn2d::test_qat_conv_bn_fusion_no_conv_bias
test/quantization/pt2e/test_quantize_pt2e_qat.py::TestQuantizePT2EQAT_ConvBn1d::test_qat_conv_bn_fusion_no_conv_bias
test/quantization/pt2e/test_quantize_pt2e_qat.py::TestQuantizePT2EQAT_ConvBn1d::test_qat_conv_bn_fusion_no_conv_bias
  /nix/store/cp3z5b1jdwa6mgfwjys8sx6vs65ygigx-python3.12-torch-2.7.1/lib/python3.12/site-packages/torch/fx/graph.py:1179: UserWarning: erase_node(batch_norm_6) on an already erased node
    warnings.warn(f"erase_node({to_erase}) on an already erased node")

test/quantization/pt2e/test_quantize_pt2e_qat.py::TestQuantizePT2EQAT_ConvBn2d::test_qat_conv_bn_fusion_no_conv_bias
test/quantization/pt2e/test_quantize_pt2e_qat.py::TestQuantizePT2EQAT_ConvBn2d::test_qat_conv_bn_fusion_no_conv_bias
test/quantization/pt2e/test_quantize_pt2e_qat.py::TestQuantizePT2EQAT_ConvBn1d::test_qat_conv_bn_fusion_no_conv_bias
test/quantization/pt2e/test_quantize_pt2e_qat.py::TestQuantizePT2EQAT_ConvBn1d::test_qat_conv_bn_fusion_no_conv_bias
  /nix/store/cp3z5b1jdwa6mgfwjys8sx6vs65ygigx-python3.12-torch-2.7.1/lib/python3.12/site-packages/torch/fx/graph.py:1179: UserWarning: erase_node(batch_norm_7) on an already erased node
    warnings.warn(f"erase_node({to_erase}) on an already erased node")

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED test/quantization/test_qat.py::TestQAT::test_qat_generic_fake_quantize - AssertionError: 0.7939453125 not greater than or equal to 0.8
==== 1 failed, 646 passed, 2148 skipped, 210 warnings in 737.01s (0:12:17) =====</pre>

python313Packages.mmcv
<pre>    ...<11 lines>...
        with_cuda=with_cuda,
        ^^^^^^^^^^^^^^^^^^^^
        with_sycl=with_sycl)
        ^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/sgyza8l7w67fvhqqz9xg2r4i3a9a0rxb-python3.13-torch-2.7.1/lib/python3.13/site-packages/torch/utils/cpp_extension.py", line 2159, in _write_ninja_file_and_compile_objects
    _run_ninja_build(
    ~~~~~~~~~~~~~~~~^
        build_directory,
        ^^^^^^^^^^^^^^^^
    ...<2 lines>...
        # that failed to build but there isn't a good way to get it here.
        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
        error_prefix='Error compiling objects for extension')
        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/sgyza8l7w67fvhqqz9xg2r4i3a9a0rxb-python3.13-torch-2.7.1/lib/python3.13/site-packages/torch/utils/cpp_extension.py", line 2522, in _run_ninja_build
    raise RuntimeError(message) from e
RuntimeError: Error compiling objects for extension

ERROR Backend subprocess exited when trying to invoke build_wheel</pre>
