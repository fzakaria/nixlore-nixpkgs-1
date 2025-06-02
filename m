From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libtorch-bin: 2.5.0 -> 2.7.0
Date: Mon, 02 Jun 2025 14:11:21 +0000
Message-ID: <412902.c2930923586@nixpkgs.nixlore.dev>
In-Reply-To: <412902@nixpkgs.nixlore.dev>
References: <412902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412902#issuecomment-2930923586
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 412902`
Commit: `3554eb308f6a2a44bbed7f24dd953d0d1cbcf850`

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- haskellPackages.hasktorch
- haskellPackages.hasktorch.doc
- haskellPackages.libtorch-ffi
- haskellPackages.libtorch-ffi.doc

  :white_check_mark: 3 packages built:

- in-formant
- libtorch-bin
- libtorch-bin.dev

---
### `aarch64-darwin`

  :x: 4 packages failed to build:

- haskellPackages.hasktorch
- haskellPackages.hasktorch.doc
- haskellPackages.libtorch-ffi
- haskellPackages.libtorch-ffi.doc

  :white_check_mark: 2 packages built:

- libtorch-bin
- libtorch-bin.dev

---

Error logs: `x86_64-linux`

haskellPackages.libtorch-ffi
<pre>
src/Torch/Internal/Managed/Cast.hs:129:28: warning: [GHC-63394] [-Wx-partial]
    In the use of ‘head’
    (imported from Prelude, but defined in GHC.List):
    "This is a partial function, it throws an error on empty lists. Use pattern matching or Data.List.uncons instead. Consider refactoring to use Data.List.NonEmpty."
    |
129 |     l <- newC10ListIValue (head xs)
    |                            ^^^^

src/Torch/Internal/Managed/Cast.hs:139:18: warning: [GHC-63394] [-Wx-partial]
    In the use of ‘head’
    (imported from Prelude, but defined in GHC.List):
    "This is a partial function, it throws an error on empty lists. Use pattern matching or Data.List.uncons instead. Consider refactoring to use Data.List.NonEmpty."
    |
139 |     let (k,v) = (head xs)
    |                  ^^^^
[102 of 105] Compiling Torch.Internal.Unmanaged.Type.TensorOptions ( src/Torch/Internal/Unmanaged/Type/TensorOptions.hs, dist/build/Torch/Internal/Unmanaged/Type/TensorOptions.o, dist/build/Torch/Internal/Unmanaged/Type/TensorOptions.dyn_o )
[103 of 105] Compiling Torch.Internal.Managed.Type.TensorOptions ( src/Torch/Internal/Managed/Type/TensorOptions.hs, dist/build/Torch/Internal/Managed/Type/TensorOptions.o, dist/build/Torch/Internal/Managed/Type/TensorOptions.dyn_o )
[104 of 105] Compiling Torch.Internal.Unmanaged.Type.Tuple ( src/Torch/Internal/Unmanaged/Type/Tuple.hs, dist/build/Torch/Internal/Unmanaged/Type/Tuple.o, dist/build/Torch/Internal/Unmanaged/Type/Tuple.dyn_o )
[105 of 105] Compiling Torch.Internal.Managed.Type.Tuple ( src/Torch/Internal/Managed/Type/Tuple.hs, dist/build/Torch/Internal/Managed/Type/Tuple.o, dist/build/Torch/Internal/Managed/Type/Tuple.dyn_o )
</pre>

---

Error logs: `aarch64-darwin`

haskellPackages.libtorch-ffi
<pre>
src/Torch/Internal/Managed/Cast.hs:129:28: warning: [GHC-63394] [-Wx-partial]
    In the use of ‘head’
    (imported from Prelude, but defined in GHC.List):
    "This is a partial function, it throws an error on empty lists. Use pattern matching or Data.List.uncons instead. Consider refactoring to use Data.List.NonEmpty."
    |
129 |     l <- newC10ListIValue (head xs)
    |                            ^^^^

src/Torch/Internal/Managed/Cast.hs:139:18: warning: [GHC-63394] [-Wx-partial]
    In the use of ‘head’
    (imported from Prelude, but defined in GHC.List):
    "This is a partial function, it throws an error on empty lists. Use pattern matching or Data.List.uncons instead. Consider refactoring to use Data.List.NonEmpty."
    |
139 |     let (k,v) = (head xs)
    |                  ^^^^
[102 of 105] Compiling Torch.Internal.Unmanaged.Type.TensorOptions ( src/Torch/Internal/Unmanaged/Type/TensorOptions.hs, dist/build/Torch/Internal/Unmanaged/Type/TensorOptions.o, dist/build/Torch/Internal/Unmanaged/Type/TensorOptions.dyn_o )
[103 of 105] Compiling Torch.Internal.Managed.Type.TensorOptions ( src/Torch/Internal/Managed/Type/TensorOptions.hs, dist/build/Torch/Internal/Managed/Type/TensorOptions.o, dist/build/Torch/Internal/Managed/Type/TensorOptions.dyn_o )
[104 of 105] Compiling Torch.Internal.Unmanaged.Type.Tuple ( src/Torch/Internal/Unmanaged/Type/Tuple.hs, dist/build/Torch/Internal/Unmanaged/Type/Tuple.o, dist/build/Torch/Internal/Unmanaged/Type/Tuple.dyn_o )
[105 of 105] Compiling Torch.Internal.Managed.Type.Tuple ( src/Torch/Internal/Managed/Type/Tuple.hs, dist/build/Torch/Internal/Managed/Type/Tuple.o, dist/build/Torch/Internal/Managed/Type/Tuple.dyn_o )</pre>

---

the haskell libtorch-ffi fails with
```
libtorch-ffi-aarch64-darwin> src/Torch/Internal/Unmanaged/Type/Generator.hs:119:55: error:
libtorch-ffi-aarch64-darwin>      error: no member named 'getDefaultCUDAGenerator' in 'at::CUDAHooksInterface'; did you mean 'getDefaultGenerator'?
libtorch-ffi-aarch64-darwin>       119 | { return new at::Generator(at::detail::getCUDAHooks().getDefaultCUDAGenerator(
libtorch-ffi-aarch64-darwin>           |                                                       ^~~~~~~~~~~~~~~~~~~~~~~
libtorch-ffi-aarch64-darwin>           |                                                       getDefaultGenerator
libtorch-ffi-aarch64-darwin>     |
libtorch-ffi-aarch64-darwin> 119 |   [C.throwBlock| at::Generator* { return new at::Generator(at::detail::getCUDAHooks().getDefaultCUDAGenerator(
libtorch-ffi-aarch64-darwin>     |                                                       ^
libtorch-ffi-aarch64-darwin>
```
It could maybe get fixed with a bump, i'll leave that to the next pull from stackage
