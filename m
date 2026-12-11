From: "impulseSecDev" <impulseSecDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: docker-sbx: missing llmman binary next to .sbx-wrapped
Date: Fri, 11 Dec 2026 14:56:07 +0000
Message-ID: <600845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/600845
X-GitHub-Login: impulseSecDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (27.05)

### Describe the bug

### Nixpkgs version

- Unstable (27.05)

### Bug Description

When running `sbx run` with `--provider` and `--model`, `docker-sbx` (`0.55.0`) fails while trying to locate `llmman` alongside its wrapped binary path:
```text
error: apply model.providers to llmman.conf: locate llmman binary: no llmman next to /nix/store/pv0vdmx5a432qql6gvk8y32wajhpf4nn-docker-sbx-0.55.0/bin/.sbx-wrapped

inspecting /nix/store/pv0vdmx5a432qql6gvk8y32wajhpf4nn-docker-sbx-0.55.0/bin/ shows only sbx and .sbx-wrapped, with no llmman binary present in bin/ or on PATH.

### Steps to reproduce

# Steps to Reproduce

## Environment

- **OS:** NixOS (`unstable`, `x86_64-linux`)
- **Package:** `docker-sbx` (`0.55.0`)
- **Store path:** `/nix/store/pv0vdmx5a432qql6gvk8y32wajhpf4nn-docker-sbx-0.55.0`

## Reproduction Steps

1. Install `docker-sbx` (`0.55.0`) on NixOS (`x86_64-linux`).
2. Run `sbx run --provider <provider> --model <model> opencode` using a configured local provider and model name.

## Observed Result

`sbx` starts the daemon and resolves the kit, then fails while attempting to locate `llmman` next to `.sbx-wrapped`:

```text
✓ started daemon (1s)
○ opencode — now ships as a kit; resolving docker.io/sbx/opencode:latest

error: apply model.providers to llmman.conf: locate llmman binary: no llmman next to /nix/store/pv0vdmx5a432qql6gvk8y32wajhpf4nn-docker-sbx-0.55.0/bin/.sbx-wrapped

### Minimal reproducer
```nix

```
### Expected behaviour

llmman is available alongside .sbx-wrapped (or resolved properly by sbx) so provider and model configuration is written to llmman.conf without error.

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.67, NixOS, 27.05 (Axolotl), 27.05.20261209.a349d4b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.35.6`
 - nixpkgs: `/nix/store/agx186f1zsr1bwdq57bf1mcz1x4nr7x7-source`

### Notify maintainers

@Skyb0rg007
@erics118
---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/600845
