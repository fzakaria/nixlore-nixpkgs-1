From: "sweiglbosker" <sweiglbosker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/foot: zsh integration uses `add-zsh-hook` without loading it
Date: Thu, 22 May 2025 02:57:17 +0000
Message-ID: <409624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/409624
X-GitHub-Login: sweiglbosker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

If `autoload -Uz add-zsh-hook` isn't present in an earlier section of `/etc/zshrc`, foot's shell integration will fail and emit an error message.

### Steps to reproduce


1. have these lines in `configuration.nix`
```nix
programs.foot.enable = true;
progams.zsh.enable = true;
```
2. run `zsh`

### Expected behaviour

the hook should be quietly added

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.14.6, NixOS, 25.05 (Warbler), 25.05.20250513.adaa24f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/x9wnkly3k1gkq580m90jjn32q9f05q2v-source`
```

### Notify maintainers

(I will fix this)

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/409624
