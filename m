From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mistral-rs: fix cuda support
Date: Tue, 25 Mar 2025 14:33:57 +0000
Message-ID: <343254.c2751473718@nixpkgs.nixlore.dev>
In-Reply-To: <343254@nixpkgs.nixlore.dev>
References: <343254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343254#issuecomment-2751473718
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does this actually work now?

Since the update to 0.5.0, `mistral-rs` doesn't build anymore from this branch.
However, rebasing on https://github.com/NixOS/nixpkgs/pull/390885 (cuda 12.8 update) was enough to fix compilation.

Now, I'm still dealing with runtime issues.
As is, `mistral-rs` server fails to find `libcuda.so`:
```
Unable to dynamically load the "cuda" shared library - searched for library names: ["libcuda.so", "libcuda64.so", "libcuda64_12.so", "libcuda64_128.so", "libcuda64_128_0.so", "libcuda64_120_8.so", "libcuda64_10.so", "libcuda64_120_0.so", "libcuda64_9.so", "libcuda.so.12", "libcuda.so.11", "libcuda.so.10", "libcuda.so.1", "libnvcuda.so", "libnvcuda64.so", "libnvcuda64_12.so", "libnvcuda64_128.so", "libnvcuda64_128_0.so", "libnvcuda64_120_8.so", "libnvcuda64_10.so", "libnvcuda64_120_0.so", "libnvcuda64_9.so", "libnvcuda.so.12", "libnvcuda.so.11", "libnvcuda.so.10", "libnvcuda.so.1"]. Ensure that `LD_LIBRARY_PATH` has the correct path to the installed library. If the shared library is present on the system under a different name than one of those listed above, please open a GitHub issue.
```
`patchelf` does not seem to be the solution as `libcuda.so` does not appear there:
```
❮ ldd ./result/bin/mistralrs-server
	linux-vdso.so.1 (0x00007f435a68a000)
	libcudart.so.12 => /nix/store/x60iykzlpn1hwb55hyqp3rbbzpqm2hj1-cuda_cudart-12.8.90-lib/lib/libcudart.so.12 (0x00007f4354200000)
	libstdc++.so.6 => /nix/store/ik84lbv5jvjm1xxvdl8mhg52ry3xycvm-gcc-14-20241116-lib/lib/libstdc++.so.6 (0x00007f4353e00000)
	libonig.so.5 => /nix/store/15qmvnshjw6gwwky040yh58029g872jn-oniguruma-6.9.10-lib/lib/libonig.so.5 (0x00007f4354562000)
	libgcc_s.so.1 => /nix/store/ik84lbv5jvjm1xxvdl8mhg52ry3xycvm-gcc-14-20241116-lib/lib/libgcc_s.so.1 (0x00007f4354534000)
	libm.so.6 => /nix/store/rmy663w9p7xb202rcln4jjzmvivznmz8-glibc-2.40-66/lib/libm.so.6 (0x00007f4354117000)
	libc.so.6 => /nix/store/rmy663w9p7xb202rcln4jjzmvivznmz8-glibc-2.40-66/lib/libc.so.6 (0x00007f4353a00000)
	/nix/store/rmy663w9p7xb202rcln4jjzmvivznmz8-glibc-2.40-66/lib/ld-linux-x86-64.so.2 => /nix/store/rmy663w9p7xb202rcln4jjzmvivznmz8-glibc-2.40-66/lib64/ld-linux-x86-64.so.2 (0x00007f435a68c000)
	libdl.so.2 => /nix/store/rmy663w9p7xb202rcln4jjzmvivznmz8-glibc-2.40-66/lib/libdl.so.2 (0x00007f435a67d000)
	libpthread.so.0 => /nix/store/rmy663w9p7xb202rcln4jjzmvivznmz8-glibc-2.40-66/lib/libpthread.so.0 (0x00007f435a678000)
	librt.so.1 => /nix/store/rmy663w9p7xb202rcln4jjzmvivznmz8-glibc-2.40-66/lib/librt.so.1 (0x00007f435a673000)
```
When trying to run the binary with `LD_LIBRARY_PATH`, I get...
```
❮ LD_LIBRARY_PATH=/run/opengl-driver/lib ./result/bin/mistralrs-server -i plain -m meta-llama/Meta-Llama-3.1-8B-Instruct -a llama
Error: DriverError(CUDA_ERROR_UNKNOWN, "unknown error")
```
FWIW, I have reloaded my NixOS config with `cudaSupport = true;` by cherry-picking the commits from https://github.com/NixOS/nixpkgs/pull/390885 on top of the latest `nixos-unstable` revision.

Here is the backtrace by the way:
```
Error: DriverError(CUDA_ERROR_UNKNOWN, "unknown error")
   0: candle_core::error::Error::bt
   1: <candle_core::cuda_backend::device::CudaDevice as candle_core::backend::BackendDevice>::new
   2: candle_core::device::Device::cuda_if_available
   3: mistralrs_server::main::{{closure}}
   4: tokio::runtime::park::CachedParkThread::block_on
   5: mistralrs_server::main
   6: std::sys::backtrace::__rust_begin_short_backtrace
   7: std::rt::lang_start::{{closure}}
   8: std::rt::lang_start_internal
   9: main
  10: __libc_start_call_main
  11: __libc_start_main_alias_2
  12: _start
```
The crash happens precisely here:
https://github.com/coreylowman/cudarc/blob/e12b2d96877d0bae7266c01df14f257e95bb0020/src/driver/safe/core.rs#L54
This is the line from where the `DriverError(CUDA_ERROR_UNKNOWN, "unknown error")` is propagated.
It corresponds to the call of [`cuInit`](https://docs.nvidia.com/cuda/cuda-driver-api/group__CUDA__INITIALIZE.html#group__CUDA__INITIALIZE_1g0a2f1517e1bd8502c7194c3a8c134bc3), [here in `cudarc`](https://github.com/coreylowman/cudarc/blob/e12b2d96877d0bae7266c01df14f257e95bb0020/src/driver/result.rs#L88-L94).

This behavior is the same whether I compile `mistral-rs` with `cudaCapabilities = [ "8.6" ]` or `cudaCapabilities = [ "9.0" ]`.
