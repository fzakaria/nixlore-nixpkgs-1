From: "Alfablos" <Alfablos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: tabbyml/tabby: cannot build with CUDA enabled
Date: Sat, 08 Feb 2025 20:05:20 +0000
Message-ID: <380441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/380441
X-GitHub-Login: Alfablos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

building with cuda enabled fails with cmake as missing dependency

### Steps to reproduce

services.tabby.acceleration = "cuda";

### Expected behaviour

tabby builds with cuda support

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

Basically an override of tabby like `.override { cudaSupport = true; }` fails because of this:
```nix
    buildFeatures = [ "ee" ]
    ++ optionals enableCuda [ "cuda" ]
  
  # and
  
  postInstall = ''
    # NOTE: Project contains a subproject for building llama-server
    # But, we already have a derivation for this
    ln -s ${lib.getExe' llama-cpp "llama-server"} $out/bin/llama-server
  ''
```
If we enable cuda support the "cuda" feature kicks in and we have have a llama-server executable in $out but at the same time we symllink it at the end of the installPhase, which results in a "file exists" error.
But even before getting there we have a "cmake: not found" error because we didn't include required dependencies (for example cudaPackage.cuda_nvcc with a gcc version <= 13, otherwise v 14.x.x will be used at the moment which is unsupported). It comes from the fact that that build feature is enabled (see above).

Since, reading from the source code, there doesn't seem to be any other effect than not building llama-cpp when `--features` does not include "cuda" (and --no-default-features is in action), I'd skip adding that feature if `cudaSupport = true` and take advantage of the overridden (with `cudaSupport = true`) llama-cpp package.
```nix
let
  # ...
  llamaccpPackage = llama-cpp.override {
    rocmSupport = enableRocm;
    cudaSupport = enableCuda;
    metalSupport = enableMetal;
  };
in
  # ...
  buildNoDefaultFeatures = true;

  buildFeatures = [ "ee" ];

  postInstall = ''
    # NOTE: Project contains a subproject for building llama-server
    # But, we already have a derivation for this
    ln -s ${lib.getExe' llama-cpp "llama-server"} $out/bin/llama-server
  ''
```
I honestly haven't tested `rocs` and `vulkan` so I won't make assumptions about those, but chances are that's the same case.
@ghthor what do you think?
I can make a PR if you want.

Also,
`services.tabby.enable = true;` and `services.tabby.accelerator = "cuda` doesn't work because of a 401 from Huggingface
As a further notice, even with a correcting (?) overlay, tabby prefers the CPU to the GPU, but this might be a different problem.

Thanks

### System metadata

$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.13.1-zen1, NixOS, 25.05 (Warbler), 25.05.20250204.799ba5b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - channels(root): `"nixos, nixpkgs"`
 - nixpkgs: `/home/antonio/.nix-defexpr/channels/nixpkgs`

### Notify maintainers

@ghthor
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
GitHub: https://github.com/NixOS/nixpkgs/issues/380441
