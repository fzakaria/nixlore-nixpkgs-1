From: "kiria-moe" <kiria-moe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: trojan-go: binary has no functions due to no tags specified in buildGoModule
Date: Sun, 30 Mar 2025 11:10:17 +0000
Message-ID: <394577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/394577
X-GitHub-Login: kiria-moe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

By default, `trojan-go` is compiled with no functions except for `-version` message. All features of `trojan-go` need to be enabled by specifying `tags = [ "api" "client" "server" "forward" "nat" "other" ]` or equivalently `tags = [ "full" ]`.

Another little thing: set `ldflags = [ "-X github.com/p4gefau1t/trojan-go/constant.Version=v0.10.6" "-X github.com/p4gefau1t/trojan-go/constant.Commit=fd344b2d01c91922d8e636d400ab17bafe078d85" ];` to make it print right version when argument `-version` provided.

### Steps to reproduce

1. Run `nix run --inputs-from . nixpkgs-unstable#trojan-go -- -client`

2. It returns:

```
flag provided but not defined: -client
Usage of /nix/store/2hl0pmfbyvipncdrpmx8mb1p8k022kp3-trojan-go-0.10.6/bin/trojan-go:
  -version
        Display version and help info
```

And it lacks other options like `-server`, `-config` and so on.

### Expected behaviour

trojan-go has functions like client or server so that we can run it as a client or server

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.82, NixOS, 24.11 (Vicuna), 24.11.20250313.cdd2ef0`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - nixpkgs: `/nix/store/vawkv67jxh8kl4flrqgpcsmn9inqgvjv-source`

### Notify maintainers

@ethancedwards8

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
GitHub: https://github.com/NixOS/nixpkgs/issues/394577
