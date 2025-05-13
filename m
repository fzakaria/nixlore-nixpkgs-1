From: "chrisportela" <chrisportela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vllm: cannot serve models using CUDA + NVIDIA 5090
Date: Tue, 13 May 2025 05:50:14 +0000
Message-ID: <406675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/406675
X-GitHub-Login: chrisportela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

- Currently `vllm` and `pytorch` are using versions without recently merged support for 5090 cards.
- To use `vllm` with a 5090 you must use at least 2.7.0 for pytorch + point `vllm` at the master branch.
- We need `vllm` to cut a new release and merge the existing PR for pytorch to fix this problem.

Since we can't do anything about it right now, this report is meant more to help anyone looking for information and also help let maintainers know that merging a newer version of `vllm` and pytorch would be very helpful at unblocking those of us with 5090s from using it.

Message when running serving a model on a 5090:
```
NVIDIA GeForce RTX 5090 with CUDA capability sm_120 is not compatible with the current PyTorch installation.
The current PyTorch install supports CUDA capabilities sm_60 sm_61 sm_70 sm_75 sm_80 sm_86 sm_89 sm_90 sm_90a sm_100.
If you want to use the NVIDIA GeForce RTX 5090 GPU with PyTorch, please check the instructions at https://pytorch.org/get-started/locally/
[snip...]
 RuntimeError: CUDA error: no kernel image is available for execution on the device
```
Researching this it appears the problem comes from both not having the latest `vllm` version (0.8.5.post1 at the time of my testing) and not using pytorch `2.7.0`.

- https://github.com/vllm-project/vllm/issues/13306
- https://github.com/pytorch/pytorch/issues/145949#issuecomment-2708878649
- https://github.com/pytorch/pytorch/issues/150733

### Steps to reproduce

1. Build using `config.cudaSupport = true;` on any branch.
```sh
nix-build --arg config "{ allowUnfree = true; cudaSupport = true; }" \
    -A python312Packages.vllm --cores 4 .
```
2. Run `vllm serve "<some model>"`
3. Observe that it detects CUDA, begins loading model, fails with error saying 5090 is not supported.

I have also tried adding more cuda versions beyond just "10.0" which didn't work.

### Expected behaviour

Successfully built `vllm` should support 5090 when CUDA is correctly configured

### Screenshots

_No response_

### Relevant log output
```console
Python 3.12.10 (main, Apr  8 2025, 11:35:47) [GCC 14.2.1 20250322] on linux
Type "help", "copyright", "credits" or "license" for more information.
>>> import torch
>>> torch.cuda.is_available()
True
>>>
```
### Additional context

Building using this [PR which upgrades to PyTorch 2.7.0](https://github.com/NixOS/nixpkgs/pull/401807) and also pointing to vllm `master` successfully builds and allows running whatever model you want.

I **am using WSL**, but that is not the source of the problems here. I have not tested on NixOS directly because the machine with the 5090 is Windows only for now. I attached the python output to show torch works enough to know CUDA is there. I have also successfully run `vllm serve ...` via a NVIDIA built docker container.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.167.4-microsoft-standard-WSL2, NixOS, 25.05 (Warbler), 25.05pre795599.3730d8a308f9`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - channels(root): `"nixos, nixos-24_11-24.11, nixos-unstable, nixos-wsl"`
 - nixpkgs: `/nix/store/b6jcsaj3yb1h4dxbg57m8gnd0lv8hgiw-nixos/nixos`

### Notify maintainers

vllm: @happysalada @CertainLach
pytorch: @teh @thoughtpolice @tscholak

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
GitHub: https://github.com/NixOS/nixpkgs/issues/406675
