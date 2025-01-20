From: "wesharper" <wesharper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: openrazer: fails to build, permission denied
Date: Mon, 20 Jan 2025 08:27:44 +0000
Message-ID: <375282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/375282
X-GitHub-Login: wesharper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

I'm attempting to use
```nix
hardware.openrazer = {
  enable = true;
  users = ["username"];
};
```

and I get a host of 'permission denied' errors.

### Steps to reproduce

Run with `pkgs.linuxPackages_testing`. I'm new to Nix, so I don't really have the best understanding of the software to give great repro steps (sorry!). Since I have a pretty new motherboard, I had to opt for the testing kernel packages just to get support for my wifi and bluetooth cards, other than that, I've tried to keep the configuration pretty simple.

It is setup using flakes, if that makes any difference.

### Expected behaviour

Should build successfully

### Screenshots

_No response_

### Relevant log output

```console
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/8bx4y3ischbinfzvj0164pv890zg2m8c-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
no configure script, doing nothing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
build flags: -j8 SHELL=/nix/store/5mh7kaj2fyv8mk4sfq1brwxgc02884wi-bash-5.2p37/bin/bash O=\$\(buildRoot\) CC=/nix/store/xcn9p4xxfbvlkpah7pwchpav4ab9d135-gcc-wrapper-14-20241116/bin/cc HOSTCC=/nix/store/xcn9p4xxfbvlkp>

:: Compiling OpenRazer kernel modules
========================================
make -C /nix/store/fvdq19nyhj06kpxxym3npnr6wjr75yfr-linux-6.13-rc6-dev/lib/modules/6.13.0-rc6/build M=/build/source/driver modules

:: Compiling OpenRazer kernel modules
========================================
make -C /nix/store/fvdq19nyhj06kpxxym3npnr6wjr75yfr-linux-6.13-rc6-dev/lib/modules/6.13.0-rc6/build M=/build/source/driver modules
make[1]: Entering directory '/nix/store/fvdq19nyhj06kpxxym3npnr6wjr75yfr-linux-6.13-rc6-dev/lib/modules/6.13.0-rc6/build'
mkdir: cannot create directory '.tmp_66': Permission denied
mkdir: cannot create directory '.tmp_69': Permission denied
mkdir: cannot create directory '.tmp_72': Permission denied
mkdir: cannot create directory '.tmp_75': Permission denied
mkdir: cannot create directory '.tmp_78': Permission denied
mkdir: cannot create directory '.tmp_81': Permission denied
mkdir: cannot create directory '.tmp_84': Permission denied
mkdir: cannot create directory '.tmp_87': Permission denied
mkdir: cannot create directory '.tmp_90': Permission denied
mkdir: cannot create directory '.tmp_93': Permission denied
mkdir: cannot create directory '.tmp_96': Permission denied
mkdir: cannot create directory '.tmp_99': Permission denied
mkdir: cannot create directory '.tmp_102': Permission denied
mkdir: cannot create directory '.tmp_105': Permission denied
mkdir: cannot create directory '.tmp_108': Permission denied
mkdir: cannot create directory '.tmp_111': Permission denied
mkdir: cannot create directory '.tmp_114': Permission denied
mkdir: cannot create directory '.tmp_117': Permission denied
mkdir: cannot create directory '.tmp_120': Permission denied
mkdir: cannot create directory '.tmp_123': Permission denied
mkdir: cannot create directory '.tmp_126': Permission denied
mkdir: cannot create directory '.tmp_129': Permission denied
mkdir: cannot create directory '.tmp_132': Permission denied
mkdir: cannot create directory '.tmp_135': Permission denied
mkdir: cannot create directory '.tmp_138': Permission denied
mkdir: cannot create directory '.tmp_141': Permission denied
/nix/store/fvdq19nyhj06kpxxym3npnr6wjr75yfr-linux-6.13-rc6-dev/lib/modules/6.13.0-rc6/source/Makefile:777: /nix/store/fvdq19nyhj06kpxxym3npnr6wjr75yfr-linux-6.13-rc6-dev/lib/modules/6.13.0-rc6/source/include/config/a>
make[1]: *** [/nix/store/fvdq19nyhj06kpxxym3npnr6wjr75yfr-linux-6.13-rc6-dev/lib/modules/6.13.0-rc6/source/Makefile:251: __sub-make] Error 2
make[1]: Leaving directory '/nix/store/fvdq19nyhj06kpxxym3npnr6wjr75yfr-linux-6.13-rc6-dev/lib/modules/6.13.0-rc6/build'
make: *** [Makefile:38: driver] Error 2
```

### Additional context

I pretty much can't install anything that relies on `openrazer` like add it to `extraKernelModules` or even `systemPackages`. I always get the same issue.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.13.0-rc6, NixOS, 25.05 (Warbler), 25.05.20250116.5df4362`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.11`
 - channels(root): `"nixos-24.05"`
 - nixpkgs: `/nix/store/l9nb64iii15y0nr37qrs1cfm6rlpg6gh-source`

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
GitHub: https://github.com/NixOS/nixpkgs/issues/375282
