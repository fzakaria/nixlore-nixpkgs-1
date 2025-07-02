From: "FireFragment" <FireFragment@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ollama-cuda: works with only subset of GPU CUDA architectures supported by ollama, not documented anywhere
Date: Wed, 02 Jul 2025 12:28:51 +0000
Message-ID: <421775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/421775
X-GitHub-Login: FireFragment
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

According to [documentation for running ollama with GPU](https://github.com/ollama/ollama/blob/main/docs/gpu.mdx):

> Ollama supports Nvidia GPUs with compute capability 5.0+ and driver version 531 and newer.

However, `ollama-cuda` Nix package supports only subset of theese CUDA architectures. When inspecting build logs of `ollama-cuda`, we find the following line printed near the beggining of compilation:
```
 -- Using CUDA architectures: 75;80;86;89;90;100;120
```
When running `ollama-cuda` on a my GPU with 6.1 compute capability, which is supported by ollama but not by the `ollama-cuda` package, as soon as I attempt to load a model, the following cryptic error arises (followed by loooooong stacktraces):
```
[GIN] 2025/07/02 - 14:20:13 | 200 |  6.234077207s |       127.0.0.1 | POST     "/api/generate"
ggml_cuda_compute_forward: RMS_NORM failed
CUDA error: no kernel image is available for execution on the device
  current device: 0, in function ggml_cuda_compute_forward at /build/source/ml/backend/ggml/ggml/src/ggml-cuda/ggml-cuda.cu:2366
  err
/build/source/ml/backend/ggml/ggml/src/ggml-cuda/ggml-cuda.cu:76: CUDA error
SIGSEGV: segmentation violation
PC=0x7f7b16424c57 m=4 sigcode=1 addr=0x206203fe0
signal arrived during cgo execution
```
This causes a lot of confusion, since there's nothing pointing user to the actual issue (which is that nixpkgs builds ollama only for subset of its supported architectures):
 -  [Ollama's documentation](https://github.com/ollama/ollama/blob/main/docs/gpu.md) says that all gpus with compute capability 5.0 and higher are supported, creating a false impression that this should also work on NixOS
 - Ollama doesn't warn the user when trying to use GPU for which it has not been built. The error message produced by ollama doesn't mention CUDA architectures or compute capabilities at all
     - Related issue in ollama: https://github.com/ollama/ollama/issues/11270
 - The counterintuitive behavior of nixpkgs limiting GPU architectures is AFAIK not documented anywhere (eg. on [NixOS Wiki article about ollama](https://wiki.nixos.org/wiki/Ollama)). The only way to discover it is through reading the build logs of `ollama-cuda`

NOTE: This is probably a regression because with older nixpkgs it worked for me.

### Steps to reproduce

**Simple:**
1. Build `ollama-cuda`
2. View build logs
3. Observe following line: ` -- Using CUDA architectures: 75;80;86;89;90;100;120`
4. Visit https://github.com/ollama/ollama/blob/main/docs/gpu.md
5. Observe following line: `Ollama supports Nvidia GPUs with compute capability 5.0+`

**Requires a specific GPU:**
1. Obtain a machine with an Nvidia GPU with compute capabiliity 5.0 - 7.0. For example, I have `GeForce GTX 1060` with compute capability 6.1
  They are listed in [this table](https://github.com/ollama/ollama/blob/main/docs/gpu.md).
2. Build `ollama-cuda` and enter shell with it
3. Run `ollama serve`. Make sure that it successfully found your GPU
4. Open terminal again and use `ollama run` to run some model, for example `ollama run qwen2.5:0.5b`
5. Observe the error

### Expected behaviour

Nixpkgs should either not limit the supported CUDA architectures or document clearly that CUDA architectures are limited by nixpkgs, so that users know the source of the error.

### Screenshots

_No response_

### Relevant log output
```console

```
### Workaround

EDIT: See [this comment](https://github.com/NixOS/nixpkgs/issues/421775#issuecomment-3689793418) for a better workaround.

See my previous workaround here
As a workaround to support my GPU, I modified the `CMAKE_CUDA_ARCHITECTURES` variable architectures manually:
```nix
pkgs.ollama-cuda.overrideAttrs (final: prev: { preBuild = ''
    cmake -B build \
      -DCMAKE_SKIP_BUILD_RPATH=ON \
      -DCMAKE_BUILD_WITH_INSTALL_RPATH=ON \
      -DCMAKE_CUDA_ARCHITECTURES='61' \

    cmake --build build -j $NIX_BUILD_CORES
  '';
  });
```
If you got here by trying to solve the same problem for yourself, replace `-DCMAKE_CUDA_ARCHITECTURES='61' ` in above code with your CUDA architecture/compute capability.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.16, NixOS, 25.05 (Warbler), 25.05.20250227.6313551`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - nixpkgs: `/nix/store/mipgp0fr3zlcihi4x7xb67v47yfxwcwh-source`

### Notify maintainers

@abysssol @dit7ya @elohmeier @prusnak

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/421775
