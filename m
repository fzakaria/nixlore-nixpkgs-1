From: "kilyanni" <kilyanni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] adaptivecpp: init at 24.06.0
Date: Mon, 09 Dec 2024 03:55:56 +0000
Message-ID: <360893.c2526808862@nixpkgs.nixlore.dev>
In-Reply-To: <360893@nixpkgs.nixlore.dev>
References: <360893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360893#issuecomment-2526808862
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It turns out I linked to the wrong path in the nix store. I now also get the `AMD_COMGR` errors, and *_hip and *_omp both show up.

Looking into the code @illuhad linked, acpp should try to run `hipcc -x ir --cuda-device-only -O3 -nogpuinc /dev/null --hip-link -### --cuda-gpu-arch=<YOUR GFX ARCH>`.
Running the command in a shell with `clr` and `rocm-device-libs` fails with
```
clang: error: cannot find ROCm device library; provide its path via '--rocm-path' or '--rocm-device-lib-path', or pass '-nogpulib' to build without ROCm device library
```
Passing `--rocm-device-lib-path` makes it run however. But `acpp` does not pass this, as long as it finds `hipcc`. It only does so as a fallback, if it doesn't find `hipcc` (instead finding `clang` for example). Forcing this fallback to always run via a patch did not solve the problem however, as it tried looking in `${rocmPackages.clr}/amdgcn/bitcode` rather than `${rocmPackages.rocm-device-libs}/amdgcn/bitcode`.

I tried re-adding the wrapper, however that didn't help at all. @yboettcher, how exactly did you pass the arguments for it to see ROCm?

Revisting the `acpp-rocm.json` file mentioned in my last comment, it seems to pass `--rocm-device-lib-path`, however it points to the (false) link into `rocmPackages.clr`. Simply forcefully replacing this file in the fixup phase did not fix it however.

One thing I noticed is that `--rocm-device-lib-path` and `--rocm-device-libs-path` (note the extra s) both appear in `AdaptiveCpp` source. However, the auto-generated json uses `..-lib-..`, where as it reads in `..-libs-..`, which seems like it might be a bug?

Nonetheless, peppering in some debug statements, it doesn't seem like it actually ever receives those arguments from the json files, so maybe this is a dead-end path anyways? Even though `acpp --help` does show the correct arguments as default, e.g.:
```
--acpp-rocm-cxx-flags=<value>
  [can also be set with environment variable: ACPP_ROCM_CXX_FLAGS=<value>]
  [default value provided by field 'default-rocm-cxx-flags' in JSON files from directories: ['/nix/store/yli7gzgjg18q83mahfinmlcj3nj1kqr9-adaptivecpp-24.06.0/etc/AdaptiveCpp'].]
  [current value: -isystem /nix/store/yli7gzgjg18q83mahfinmlcj3nj1kqr9-adaptivecpp-24.06.0/include/AdaptiveCpp/hipSYCL/std/hiplike -isystem /nix/store/nha35i03qnyfvdpb14glfxw8mrv2fww4-clang-17.0.6-dev/include -U__FLOAT128__ -U__SIZEOF_FLOAT128__ -I/nix/store/24zx3a3b1vcyb6a76px1f9vbbcjvq40z-clr-6.0.2/include --rocm-device-libs-path=/nix/store/8miza8sk0ky5n3s98rzfwsq2vssf94bh-rocm-device-libs-6.0.2/amdgcn/bitcode --rocm-path=/nix/store/24zx3a3b1vcyb6a76px1f9vbbcjvq40z-clr-6.0.2 -fhip-new-launch-api -mllvm -amdgpu-early-inline-all=true -mllvm -amdgpu-function-calls=false -D__HIP_ROCclr__]
 The arguments passed to the compiler to compile for the ROCm backend
```
If you want to try the patch-stuff I did, I've put it in a separate branch for now to keep this one somewhat merge-able. See [blenderfreaky:adaptivecpp-amd](/blenderfreaky/nixpkgs/tree/adaptivecpp-amd)
