From: "phiadaarr" <phiadaarr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python3packages.openai-triton-no-cuda not importable
Date: Tue, 23 Jan 2024 14:46:06 +0000
Message-ID: <283235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/283235
X-GitHub-Login: phiadaarr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
On system without NVIDIA-GPU, triton requires both `setuptools` and `ptxas` during import and crashes as they are not bundled with triton.

To resolve the `setuptools` issue, we could probably just add `setuptools` to the list of dependencies.

Regarding `ptxas`: I see that `ptxas` is explicitly removed from triton via a patch in nixpkgs. I do not know why and also do not know what the package is supposed to be doing. Looking into the triton sources, I have the impression that it is something cuda-related, so it should be possible to entirely remove `ptxas` to let triton run on machines without NVIDIA GPUs.

### Steps To Reproduce
1. flake.nix:
```
{
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    flake-utils.url = "github:numtide/flake-utils";
  };
  outputs = { self, nixpkgs, flake-utils }:
    flake-utils.lib.eachDefaultSystem (system:
      let
        pkgs = import nixpkgs {
          inherit system;
          config.allowUnfree = true;
        };
      in {
        devShells.default = pkgs.mkShell {
          buildInputs = [
            (pkgs.python3.withPackages
              (ps: [ ps.openai-triton-no-cuda ps.setuptools ]))
          ];
          shellHook = ''
            python3 -c "import triton"
          '';
        };
      });
}
```
2. Run `nix develop` in the directory in which the flake is saved.

### Expected behavior
Python should be able to import triton.

### Notify maintainers

@SomeoneSerge @Madouura

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.74, NixOS, 23.11 (Tapir), 23.11.20240120.1b64fc1`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(philipp): `"nixos-23.05"`
 - channels(root): `"nixos-23.11"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/283235
