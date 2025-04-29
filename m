From: "pbek" <pbek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: pkgs.jetbrains.plugins.addPlugins cfg.phpstorm.package [ "github-copilot" ]
Date: Tue, 29 Apr 2025 07:56:56 +0000
Message-ID: <402761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/402761
X-GitHub-Login: pbek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Steps to reproduce

- Use `pkgs.jetbrains.plugins.addPlugins cfg.phpstorm.package [ "github-copilot" ]` in your nix config as package
- Build is breaking since the upgrade to Jetbrains 2025.1 (it works without using the GitHub Copilot plugin)

### Can Hydra reproduce this build failure?

Please select the Hydra Status.

### Link to Hydra build job

_No response_

### Relevant log output

```console
error: builder for '/nix/store/d069fwarkik8g5r37c2ysx9j708nf9py-jetbrains-plugin-17718.drv' failed with exit code 2;
       last 9 log lines:
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/nbbpx7sdv74by88d9vpd2wv2yr6g7zg0-source
       > source root is source
       > Running phase: patchPhase
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: configurePhase
       > no configure script, doing nothing
       > Running phase: buildPhase
       > expr: syntax error: unexpected argument '41911289'
       For full logs, run:
         nix log /nix/store/d069fwarkik8g5r37c2ysx9j708nf9py-jetbrains-plugin-17718.drv
error: 1 dependencies of derivation '/nix/store/kp6i09c0xy4x1j25v4kq1i57nfzm1wr3-phpstorm-with-plugins-2025.1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/4y2rkb2vnz4q7a7qiisb6yh1s6nb6h83-man-paths.drv' failed to build
error: 1 dependencies of derivation '/nix/store/084rsbfbn5n0mvdzr9lbfykmab9kfamm-phpstorm-with-plugins-2025.1_fish-completions.drv' failed to build
error: 1 dependencies of derivation '/nix/store/wf2kdhgzp45c4h43z3nhvfi2w4r0dz7x-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/7wp5is0cp6p6n6a15di7jllm55f19a4b-nixos-system-caliban-25.05.20250427.5461b7f.drv' failed to build
┏━ 1 Errors:
┃ error: builder for '/nix/store/d069fwarkik8g5r37c2ysx9j708nf9py-jetbrains-plugin-17718.drv' failed with exi…
┃        last 9 log lines:
┃        > Running phase: unpackPhase
┃        > unpacking source archive /nix/store/nbbpx7sdv74by88d9vpd2wv2yr6g7zg0-source
┃        > source root is source
┃        > Running phase: patchPhase
┃        > Running phase: updateAutotoolsGnuConfigScriptsPhase
┃        > Running phase: configurePhase
┃        > no configure script, doing nothing
┃        > Running phase: buildPhase
┃        > expr: syntax error: unexpected argument '41911289'
┃        For full logs, run:
┃          nix log /nix/store/d069fwarkik8g5r37c2ysx9j708nf9py-jetbrains-plugin-17718.drv
┣
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.13.9, NixOS, 25.05 (Warbler), 25.05.20250424.f771eb4`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.2`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/9bf6rbwn78p18vb6a6wvvbc8g596bcfn-707m8gfbdyxhg1sgkiw5x9zh84ya012r-source`

### Notify maintainers

@dritter @tymscar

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
GitHub: https://github.com/NixOS/nixpkgs/issues/402761
