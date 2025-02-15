From: "happenslol" <happenslol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: vesktop
Date: Sat, 15 Feb 2025 18:08:41 +0000
Message-ID: <382379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/382379
X-GitHub-Login: happenslol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Steps to reproduce

Build failure happens when enabling the `withMiddleClickScroll` option:

```nix
(vesktop.override { withMiddleClickScroll = true })
```

### Can Hydra reproduce this build failure?

No, Hydra cannot reproduce this build failure.

### Link to Hydra build job

_No response_

### Relevant log output

```console
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/17qff1mgfgr5l4d9rslld9idhizpw442-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
applying patch /nix/store/9dnnv2qbsi3m4k5mcikqhh5jgr89sas1-disable_update_checking.patch
patching file src/main/index.ts
Hunk #1 succeeded at 20 with fuzz 1.
applying patch /nix/store/d1hchf22ds1k1cv757q81j4261ikq2vh-fix_read_only_settings.patch
patching file src/main/settings.ts
Hunk #1 succeeded at 27 (offset 1 line).
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
no configure script, doing nothing
Executing pnpmConfigHook
Configuring pnpm store
Installing dependencies
Lockfile is up to date, resolution step is skipped
Packages: +666

Progress: resolved 0, reused 1, downloaded 0, added 0
 ERR_PNPM_EAGAIN  EAGAIN: resource temporarily unavailable, copyfile '/build/tmp.E6zKnRrnFD/v3/files/f9/136e7e0b06da74cc7cf349223a95bb17626ca730ed87fdf7415dc7ecf8d5157ad51a360eaf46132f3da555ecdeb05123f11cb337a67179498105e40b18b9d4' -> '/build/source/node_modules/@electron/get_tmp_56/dist/cjs/Cache.js'
Progress: resolved 0, reused 1, downloaded 0, added 0
```

### Additional context

The build log is slightly different and fails on a different file each time. However, it can consistently be fixed by removing the option and never fails without it.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.12, NixOS, 25.05 (Warbler), 25.05.20250213.2ff53fe`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - nixpkgs: `/nix/store/gbvafd2vji5gy46210ri488asgn296hp-source`

### Notify maintainers

@getchoo @Scrumplex @vgskye @pluiedev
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
GitHub: https://github.com/NixOS/nixpkgs/issues/382379
