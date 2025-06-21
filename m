From: "chopper2000uk" <chopper2000uk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: opensnitch: 4 digit version breaks opensnitch-ui connection
Date: Sat, 21 Jun 2025 14:44:11 +0000
Message-ID: <418773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/418773
X-GitHub-Login: chopper2000uk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

The `opensnitch` package version `1.7.0.0` with 4 numbers used for both the git tag and the daemon/ui version number breaks the `check_versions` in `opensintch-ui` which expects 3 (major, minor, patch). 

https://github.com/evilsocket/opensnitch/blob/5bf02e6f706a9ffccc2206cff26a64b328496042/ui/opensnitch/service.py#L801

https://github.com/evilsocket/opensnitch/blob/5bf02e6f706a9ffccc2206cff26a64b328496042/ui/opensnitch/utils/__init__.py#L285-L287


Also noticed the `opensitch-ui` package might be missing a small change:
https://github.com/NixOS/nixpkgs/blob/08f22084e6085d19bcfb4be30d1ca76ecb96fe54/pkgs/by-name/op/opensnitch-ui/package.nix#L44

https://github.com/evilsocket/opensnitch/blob/5bf02e6f706a9ffccc2206cff26a64b328496042/ui/Makefile#L8


### Steps to reproduce

Run `opensnitch-ui --debug`

No values are shown in status bar, i.e. `Daemon version` and all tabs are empty, except any loaded rules.

Reported as:
> Ping exception:  too many values to unpack (expected 3)

### Expected behaviour

Show the information retrieved from opensnitchd.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.34, NixOS, 25.11 (Xantusia), 25.11.19700101.dirty`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - nixpkgs: `/nix/store/dxc2swd4dhdxnxjiji62b1z0nb5sms0x-source`

### Notify maintainers

@onny @LordGrimmauld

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
GitHub: https://github.com/NixOS/nixpkgs/issues/418773
