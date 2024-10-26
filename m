From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.bitsandbytes: 0.43.1 -> 0.43.3
Date: Sat, 26 Oct 2024 10:24:41 +0000
Message-ID: <343246.c2439480101@nixpkgs.nixlore.dev>
In-Reply-To: <343246@nixpkgs.nixlore.dev>
References: <343246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343246#issuecomment-2439480101
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, I investigated some more.

## Problem
When `cudaSupport` is enabled, the cuda variant of the library is built `libbitsandbytes_cuda124.so` instead of the native CPU one `libbitsandbytes_cpu.so`.
However, at runtime, [they decide whether to load the cuda library or not depending on `torch.cuda.is_available()`](https://github.com/bitsandbytes-foundation/bitsandbytes/blob/9568735b21b9325e4789d6a5004517f2287f47c8/bitsandbytes/cuda_specs.py#L34-L35). However, this will return `False` on any system where there is no GPU available.
Hence, it falls back to trying to load the native `_cpu.so` library, which has not been built and thus doesn't exist.

**[Relevant code](https://github.com/bitsandbytes-foundation/bitsandbytes/blob/9568735b21b9325e4789d6a5004517f2287f47c8/bitsandbytes/cextension.py#L81-L90)**

In this function, `cuda_specs` will evaluate to `None` and the whole `if` statement will not trigger.

## Solution
The best solution I found was to:
1. ignore the `get_cuda_specs()` result and enter the `if` statement unconditionally.
2. bypass the call to `get_cuda_bnb_library_path(cuda_specs)` and hardcode the library path here (`PACKAGE_DIR / "libbitsandbytes_cuda124.so"`).

Now everything builds and imports fine. No more error messages.

## Result (with `cudaSupport = true`)

```
bitsandbytes> Running phase: pythonImportsCheckPhase
bitsandbytes> Executing pythonImportsCheckPhase
bitsandbytes> Check whether the following modules can be imported: bitsandbytes
┏━ Dependency Graph:
┃ ✔ python3.12-bitsandbytes-0.44.1 ⏱ 3m26s
┣━━━ Builds
┗━ ∑ ⏵ 0 │ ✔ 1 │ ⏸ 0 │ Finished at 12:21:35 after 3m29s
/nix/store/5n0nma25svsbw15x0qcj4sqyl8syrnyp-python3.12-bitsandbytes-0.44.1
```
