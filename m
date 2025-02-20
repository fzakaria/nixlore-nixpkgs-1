From: "catern" <catern@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: xpra: libexec executables are unwrapped
Date: Thu, 20 Feb 2025 14:19:58 +0000
Message-ID: <383658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/383658
X-GitHub-Login: catern
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

The executables installed in libexec/xpra (e.g. `libexec/xpra/auth_dialog`) are Python programs, but they're not wrapped, so they can't find their dependencies and fail to run.

### Steps to reproduce

Run <xpra-path>/libexec/xpra/auth_dialog

### Expected behaviour

startup successfully (it should have a help message when run with no arguments)

### Screenshots

_No response_

### Relevant log output
```console
Traceback (most recent call last):
  File "/nix/store/ng20vsrvai62dsy87b41filsqs6j69z4-xpra-6.2.2/libexec/xpra/auth_dialog", line 5, in <module>
    from xpra.platform import program_context
ModuleNotFoundError: No module named 'xpra'
```
### Additional context

I believe this may be the underlying cause of [#96035](https://github.com/NixOS/nixpkgs/issues/96035)

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.9+bpo-amd64, Debian GNU/Linux, 12 (bookworm), nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.11`
 - channels(birdpet): `"nixpkgs"`
 - channels(ksongnichols): `"nixpkgs-20.09pre224406.5f14d99efed"`
 - channels(sbaugh): `"nixpkgs-24.05pre604449.807c549feabc"`
 - channels(root): `"nixos-24.11, nixos-unstable"`
 - nixpkgs: `/home/sbaugh/.nix-defexpr/channels/nixpkgs`

### Notify maintainers

@offlinehacker
@numinit
@mvnetbiz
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
GitHub: https://github.com/NixOS/nixpkgs/issues/383658
