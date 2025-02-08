From: "sskver" <sskver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vesktop: screenshare degradation
Date: Sat, 08 Feb 2025 19:07:14 +0000
Message-ID: <380429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/380429
X-GitHub-Login: sskver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

The electron version that is being used in the vesktop package breaks screenshare functionality on wayland. Desktop portal isn't popping up like it does in electron 32 for example.

### Steps to reproduce

- Use the latest vesktop package
- Try screensharing on any wayland environment
- Desktop portal picker wont show up, and vesktop will only see certain apps? -> seems to be Xwayland stuff only?

### Expected behaviour

Desktop portal picker for screen/window/region should show up

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

Overriding the electron package with an older version, fixes it.
```nix
(vesktop.override {
   electron = pkgs.electron_32;
})
```

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.13.1-zen1, NixOS, 25.05 (Warbler), 25.05.20250207.dd81bdc`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/r9mhkxpkf68y3vk2hyqjpk7s0x9hspqq-source`

### Notify maintainers

@getchoo @Scrumplex @vgskye @pluiedev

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
GitHub: https://github.com/NixOS/nixpkgs/issues/380429
