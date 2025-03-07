From: "smaeul" <smaeul@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: openvino: CPU plugin missing on ARM
Date: Fri, 07 Mar 2025 21:31:23 +0000
Message-ID: <388048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/388048
X-GitHub-Login: smaeul
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (24.11)

### Describe the bug

The nix package for OpenVINO only builds the "intel_cpu" plugin on x86_64:
```nix
     (cmakeBool "ENABLE_INTEL_CPU" stdenv.hostPlatform.isx86_64)
```
Despite the name, the plugin is not just for Intel CPUs. It also supports ARMv7, AArch64, and RISC-V. See https://github.com/openvinotoolkit/openvino/blob/2024.6.0/src/plugins/intel_cpu/CMakeLists.txt

### Steps to reproduce

1. Run OpenVINO on an AArch64 board
2. Observe that the CPU device is unavailable:
```
$ nix-shell -p python312Packages.openvino --run 'python -c "import openvino; openvino.Core().get_default_context(\"CPU\")"'
Traceback (most recent call last):
  File "<string>", line 1, in <module>
RuntimeError: Exception from src/inference/src/cpp/core.cpp:261:
Exception from src/inference/src/dev/core_impl.cpp:566:
Device with "CPU" name is not registered in the OpenVINO Runtime
```
### Expected behaviour

The CPU device, provided by the intel_cpu plugin, should be available

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata

 - system: `"aarch64-linux"`
 - host os: `Linux 6.6.79, NixOS, 24.11 (Vicuna), 24.11.20250223.04ef94c`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - nixpkgs: `/nix/store/qxm3knblqapg1463b1pwjn7isla5v164-source`

### Notify maintainers

@tfmoraes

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
GitHub: https://github.com/NixOS/nixpkgs/issues/388048
