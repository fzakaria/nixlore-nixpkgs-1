From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: evcxr (aarch64-darwin)
Date: Thu, 15 May 2025 02:47:33 +0000
Message-ID: <407234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/407234
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Steps to reproduce

Broken on aarch64-darwin by 8c22d0fafc10e8706c83bc2d9aebe062e2d157f6 which adds a dependency on mold, which doesn't build for darwin.

Mold is a linker; it is not required for this to build (even on linux), unclear why the dependency was added. There is a comment about an error that doesn't come up for me on x86_64-linux; perhaps a runtime error?
```
$ nix build github:nixos/nixpkgs/7f8abfe980eb2ec5f3257c34aa4b4f0c3ca7002e#evcxr
error:
       … while calling the 'derivationStrict' builtin
         at <nix/derivation-internal.nix>:37:12:
           36|
           37|   strict = derivationStrict drvAttrs;
             |            ^
           38|

       … while evaluating derivation 'evcxr-0.19.0'
         whose name attribute is located at /nix/store/d7h0cjzmnsrfz6wa5jdsnw24ix7l1zgx-source/pkgs/stdenv/generic/make-derivation.nix:439:13

       … while evaluating attribute 'postInstall' of derivation 'evcxr-0.19.0'
         at /nix/store/d7h0cjzmnsrfz6wa5jdsnw24ix7l1zgx-source/pkgs/by-name/ev/evcxr/package.nix:65:3:
           64|
           65|   postInstall =
             |   ^
           66|     let

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: Package ‘mold-2.39.1’ in /nix/store/d7h0cjzmnsrfz6wa5jdsnw24ix7l1zgx-source/pkgs/by-name/mo/mold/package.nix:120 is marked as broken, refusing to evaluate.

       a) To temporarily allow broken packages, you can use an environment variable
          for a single invocation of the nix tools.

            $ export NIXPKGS_ALLOW_BROKEN=1

          Note: When using `nix shell`, `nix build`, `nix develop`, etc with a flake,
                then pass `--impure` in order to allow use of environment variables.

       b) For `nixos-rebuild` you can set
         { nixpkgs.config.allowBroken = true; }
       in configuration.nix to override this.

       c) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
         { allowBroken = true; }
       to ~/.config/nixpkgs/config.nix.
```
### Can Hydra reproduce this build failure?

Please select the Hydra Status.

### Link to Hydra build job

Hydra hasn't build for aarch64-darwin yet: https://hydra.nixos.org/job/nixpkgs/trunk/evcxr.aarch64-darwin/all

### Relevant log output
```console
See above
```
### Additional context

@eljamm -- for me, it seems to build fine without `mold` on linux. Would you consider removing the dependency on mold (or making it conditional on linux) to fix the darwin build?

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.4.0, macOS 15.4.1`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.2`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/store/vqld0p99ghlpkxmcqc291cyv216acr7b-source`

### Notify maintainers

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/407234
