From: "makoConstruct" <makoConstruct@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: windsurf: collision with vscode
Date: Thu, 13 Feb 2025 01:57:36 +0000
Message-ID: <381627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/381627
X-GitHub-Login: makoConstruct
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

windsurf seems to have a "collision" with vscode.

```
[mako@yoga:~]$ sudo nixos-rebuild switch --flake ./nixos_config#yoga
[sudo] password for mako: 
building the system configuration...
error: builder for '/nix/store/8jdpzsbwbpgyyckmh5rf3wgdk682hk4p-home-manager-path.drv' failed with exit code 25;
       last 1 log lines:
       > error: collision between `/nix/store/fv48fk6sgrc99msz0yyhvh29xfxnfjai-windsurf-1.2.6/lib/vscode/chrome_100_percent.pak' and `/nix/store/dck1mlz2mqw4r0wlzigzzimkrqgggp1g-vscode-1.97.0/lib/vscode/chrome_100_percent.pak'
```

Probably related to the collision between vscode and vscodium: #342052 . Mentioned in the request for windsurf: https://github.com/NixOS/nixpkgs/issues/356478#issuecomment-2559417152 .

The workaround,`lib.hiPrio` works for me, but from what I can tell this kind of thing isn't supposed to happen, yeah?

### Steps to reproduce

install both vscode and windsurf. If that doesn't work, also try installing cursor.

### Expected behaviour

There shouldn't be collisions

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.9, NixOS, 24.11 (Vicuna), 24.11.20250115.e24b4c0`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.11`
 - channels(mako): `""`
 - nixpkgs: `/nix/store/awsvw44jla0idziiks2zwgzslfd2dczn-source`


### Notify maintainers

@xiaoxiangmoe @drupol @GaetanLepage 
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
GitHub: https://github.com/NixOS/nixpkgs/issues/381627
