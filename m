From: "axman6" <axman6@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cocotb: marked as broken on aarch64-darwin due to missing ghdl dependency
Date: Wed, 26 Feb 2025 01:01:44 +0000
Message-ID: <385137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/385137
X-GitHub-Login: axman6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

Currently the `cocotb` python package is [marked as broken on darwin](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/python-modules/cocotb/default.nix#L77) because `GHDL`, used by its tests, is [only supported on linux and  x86_64-darwin](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/gh/ghdl/package.nix#L145). The cocotb package installs fine on darwin, so it doesn't feel correct to say it's broken on darwin, since cocotb can be used with other simulators such as `nvc`.

The cocotb package is supported in homebrew, and GHDL is also [supported on x86_64 and aarch64 darwin](https://github.com/Homebrew/homebrew-cask/blob/HEAD/Casks/g/ghdl.rb) by using the binary releases (I'll make a separate issue about GHDL on aarch64).

Some possible suggestions to improve things are:

 - set `doCheck = doCheck && !(stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64)`
 - determine the set of tests which require GHDL and optionally add them to [`disableTests`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/python-modules/cocotb/default.nix#L50) and make ghdl an optional input to `nativeCheckInputs`.
 - Try to run the tests using another simulator which is supported on aarch64-darwin (`nvc` is a possibility but it isn't as well supported by cocotb, and may require rewrites of tests from cocotb, which would be problematic).
 - Determine how to build GHDL for aarch64 so it's no longer broken (I'll make a ticket for this).

### Steps to reproduce

`nix build nixpkgs#python3Packages.cocotb` on aarch64-darwin.

### Expected behaviour

cocotb should build and be installed.

### Screenshots

_No response_

### Relevant log output

```console
$ nix build nixpkgs#python3Packages.cocotb --no-link
error:
       … while evaluating the attribute 'drvPath'
         at /nix/store/3k5qa48rvdjwk8brjd5fgx2vxficznqm-source/lib/customisation.nix:418:7:
          417|     // {
          418|       drvPath =
             |       ^
          419|         assert condition;

       … while evaluating the attribute 'drvPath'
         at /nix/store/3k5qa48rvdjwk8brjd5fgx2vxficznqm-source/lib/customisation.nix:418:7:
          417|     // {
          418|       drvPath =
             |       ^
          419|         assert condition;

       … in the condition of the assert statement
         at /nix/store/3k5qa48rvdjwk8brjd5fgx2vxficznqm-source/lib/customisation.nix:419:9:
          418|       drvPath =
          419|         assert condition;
             |         ^
          420|         drv.drvPath;

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: Package ‘python3.12-cocotb-1.9.2’ in /nix/store/3k5qa48rvdjwk8brjd5fgx2vxficznqm-source/pkgs/development/python-modules/cocotb/default.nix:73 is marked as broken, refusing to evaluate.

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

### Additional context

_No response_

### System metadata

nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.3.0, macOS 15.3.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.24.11`
 - channels(root): `""`
 - nixpkgs: `/Users/axman/.nix-defexpr/channels/nixpkgs`

### Are you using nix-darwin?

Yes, I am using nix-darwin.

### Notify maintainers

@matthuszagh, @jleightcap
---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+darwin%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/385137
