From: "yannham" <yannham@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cudaPackages: generalize and refactor setup hooks
Date: Tue, 12 Mar 2024 10:51:11 +0000
Message-ID: <281576.c1991353971@nixpkgs.nixlore.dev>
In-Reply-To: <281576@nixpkgs.nixlore.dev>
References: <281576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281576#issuecomment-1991353971
X-GitHub-Login: yannham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here is a summary of build failures (

- `colmapWithCuda`: depends on free-image marked as insecure
- `cudaPackages.cuda-samples`: same
- `cudaPackages.cuda_compat`: unsupported platform
- `cudaPackages.cudnn_7_4/7_6/8_0/8_1/8_2/8_3/8_4/8_5/8_6/8_7/8_8`: marked as broken
- `cudaPackages.cutensor_1_3/4/5/`:
  ```
  > libcutensor: 'lib/12' does not exist, only found:
  > lib/11.0 
  > lib/10.2
  > lib/11
  > This release might not support your CUDA version
  ```
- `cudaPackages.libcudla`: unsupported platform
- `nsight_compute`: unsatisfied deps for autopatch elf (doesn't look like cuda-related, it's missing libgstreamer, libtiff, etc.)
- python3-jax: tests failing (FAILED tests/sparse_test.py::cuSparseTest::test_coo_spmv9 - NotImplementedError: MLIR translation rule for primitive 'coo_spmv' not fou...)
- `python3Packages.tnesorflowWithCuda`/`tts`: failure loading derivations (seems like a CI error)

All the rest is passing. Is there anything in here that wasn't failing already? It doesn't look like so, but I can't be 100% percent sure. Let me also retry the current version of this PR on the jetson.
