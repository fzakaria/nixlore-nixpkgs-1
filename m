From: "yzx9" <yzx9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.warp-lang: init at 1.7.2.post1
Date: Wed, 18 Jun 2025 07:50:22 +0000
Message-ID: <412838.c2983083204@nixpkgs.nixlore.dev>
In-Reply-To: <412838@nixpkgs.nixlore.dev>
References: <412838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412838#issuecomment-2983083204
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@GaetanLepage Thanks for your review! I was able to build the package successfully on both `aarch64-darwin` and `x86_64-linux` ([OfBorg can handle that too](https://github.com/NixOS/nixpkgs/runs/43484087195)). On Linux, I tested it both with and without `cudaSupport` and `libmathdSupport`.

I did notice that the `aarch64-linux` build failed on OfBorg due to [a segmentation fault during unit tests](https://github.com/NixOS/nixpkgs/runs/43595848844). I suspect it’s related to the same SIM module issue I mentioned earlier, and I’m currently working on reproducing it.

**Update**: ~~I wasn’t able to reproduce the issue on my `aarch64-linux` environment, which is emulated on `x86_64-linux`.~~ No, I can

Update 2: I can reproduce the build failure after rebase to latest commits, caused by paddlepaddle interop tests
```console
test_dlpack_warp_to_torch_cpu (warp.tests.interop.test_dlpack.TestDLPack.test_dlpack_warp_to_torch_cpu) ... ok
test_dlpack_warp_to_torch_v2_cpu (warp.tests.interop.test_dlpack.TestDLPack.test_dlpack_warp_to_torch_v2_cpu) ... ok
test_dlpack_warp_to_warp_cpu (warp.tests.interop.test_dlpack.TestDLPack.test_dlpack_warp_to_warp_cpu) ... ok
test_device_conversion_cpu (warp.tests.interop.test_jax.TestJax.test_device_conversion_cpu) ... ok
test_dtype_from_jax (warp.tests.interop.test_jax.TestJax.test_dtype_from_jax) ... ok
test_dtype_to_jax (warp.tests.interop.test_jax.TestJax.test_dtype_to_jax) ... ok
test_array_ctype_from_paddle_cpu (warp.tests.interop.test_paddle.TestPaddle.test_array_ctype_from_paddle_cpu) ... FAIL
test_device_conversion_cpu (warp.tests.interop.test_paddle.TestPaddle.test_device_conversion_cpu) ... ok
test_direct_cpu (warp.tests.interop.test_paddle.TestPaddle.test_direct_cpu) ... malloc(): unaligned tcache chunk detected
/nix/store/c15sc6xcm41dd11draflv8nn84br7zki-unittest-check-hook/nix-support/setup-hook: line 6:  1324 Aborted                 (core dumped) /nix/store/8w718rm43x7z73xhw9d6vh8s4snrq67h-python3-3.12.10/bin/python3.12 -m unittest discover "${flagsArray[@]}"
```
