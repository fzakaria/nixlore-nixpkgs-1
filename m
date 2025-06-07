From: "lilith-aster" <lilith-aster@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: wrangler
Date: Sat, 07 Jun 2025 05:28:45 +0000
Message-ID: <414649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/414649
X-GitHub-Login: lilith-aster
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

Just run `nix-shell -p wrangler`

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

I only found builds for `release-21.05` for wrangler on hydra

### Relevant log output
```console
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/6a9bx1viknibvpss5rqdlw2mx305aay3-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
no configure script, doing nothing
Executing pnpmConfigHook
Configuring pnpm store
cp: error writing '/build/tmp.33vz5KORnR/v3/files/ee/078d384a3021fb691e3a23e6d9fe63b83c0be59f0a3fe69a660c51c109b02d84ae2467b9ff65f3b19c486eaff92677a5097c2e0be9ce0b8cafbde318316ed1-exec': No space left on device
<3817 lines like above(No spave left on device while `cp`)>
```
### Additional context

Note that my disk space is 100% enough :) This seem's like an pnpm issue.

There are existing issues for wrangler, but none seems related to this problem.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.14.4-zen1, NixOS, 25.05 (Warbler), 25.05.20250504.979daf3`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - nixpkgs: `/nix/store/708n1gvb7yizlay48z15cx51ciicvv2a-source`

### Notify maintainers

@seanrmurphy @dezren39 @ryand56 @ezrizhu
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
GitHub: https://github.com/NixOS/nixpkgs/issues/414649
