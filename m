From: "stephen-huan" <stephen-huan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.jax: add missing cuda libraries
Date: Mon, 03 Feb 2025 05:04:26 +0000
Message-ID: <375186.c2629973535@nixpkgs.nixlore.dev>
In-Reply-To: <375186@nixpkgs.nixlore.dev>
References: <375186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375186#issuecomment-2629973535
X-GitHub-Login: stephen-huan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tried pallas, but couldn't reproduce the error. I suspect it has nothing to do with xla custom calls, since the compilation has already happened (and should not need a compiler) but rather is unique to the triton support in [jaxlib](https://github.com/jax-ml/jax/blob/da97ee2591fa4002c8719639ad759ab3b07f82b7/jaxlib/gpu/triton_kernels.cc#L108-L114) since it jit compiles.
```cpp
  // TODO(cjfj): Support `TRITON_PTXAS_PATH` environment variable?
  int cc_major = compute_capability / 10;
  int cc_minor = compute_capability % 10;
  JAX_ASSIGN_OR_RETURN(
      std::vector<uint8_t> module_image,
      stream_executor::CompileGpuAsm(cc_major, cc_minor, ptx.data(),
                                     stream_executor::GpuAsmOpts{}));
```
Not sure why pallas doesn't trigger this codepath as pallas lowers to triton on gpu but considering `jax.jit` works, it's possible the pallas backend is compiled "jit but more aot" than the jax-triton approach (if that makes any sense). It's also not clear to me what the difference between jax-cuda12-pjrt and jax-cuda12-plugin is, and why jax successfully finds ptxas in jax-cuda12-pjrt for `jax.jit` but only searches jax-cuda12-plugin for the jax-triton triton kernel.
