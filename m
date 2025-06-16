From: "relief-melone" <relief-melone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: podman: 5.5.1 breaks cdi
Date: Mon, 16 Jun 2025 19:18:53 +0000
Message-ID: <417312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/417312
X-GitHub-Login: relief-melone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

It looks like with the update to 5.5.1 at least nvidia devices can not be used anymore. So e.g.
```sh
podman run --rm --device nvidia.com/gpu=all --security-opt=label=disable ubuntu nvidia-smi -L
# Error: setting up CDI devices: unresolvable CDI devices nvidia.com/gpu=all
```
will fail to execute. Falling back to 5.4.1 solves the error so adding an overlay
```nix
{ pkgs, ....}:
{
  nixpkgs.overlays = [
    (final: prev: {
      podman = prev.podman.overrideAttrs (old: {
        version = "5.4.1";
        src = pkgs.fetchFromGitHub {
          owner = "containers";
          repo = "podman";
          tag = "v${version}";
          hash = "sha256-RirMBb45KeBLdBJrRa86WxI4FiXdBar+RnVQ2ezEEYc=";
        };
      });
    })
  ];
}
```will fix the issue. and in my case will return the graphics card
```sh
podman run --rm --device nvidia.com/gpu=all --security-opt=label=disable ubuntu nvidia-smi -L
# GPU 0: NVIDIA GeForce RTX 4090 Laptop GPU (UUID: GPU-<uuid>)
```
### Steps to reproduce
```sh
podman run --rm --device nvidia.com/gpu=all --security-opt=label=disable ubuntu nvidia-smi -L
# Error: setting up CDI devices: unresolvable CDI devices nvidia.com/gpu=all
```
### Expected behaviour

the name of the gpu should be outputted with the command in steps to reproduce

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.15.2, NixOS, 25.11 (Xantusia), 25.11.20250613.ee930f9`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - nixpkgs: `/nix/store/y09nwqrqgyg21nsykhcjjw8q4fikjjmm-nixpkgs/nixpkgs`

### Notify maintainers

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
GitHub: https://github.com/NixOS/nixpkgs/issues/417312
