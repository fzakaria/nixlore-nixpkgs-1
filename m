From: "simonzkl" <simonzkl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: curl: Unexpected error 9 on netlink descriptor 60
Date: Mon, 13 Jan 2025 20:05:55 +0000
Message-ID: <373540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/373540
X-GitHub-Login: simonzkl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (24.11)

### Describe the bug

After updating `nixos-24.11` to `635e887b48521e912a516625eee7df6cf0eba9c1`, I'm running into error `Unexpected error 9 on netlink descriptor 60` while pulling flake inputs with Nix (using libcurl).



### Steps to reproduce

It's hard to reproduce, but this sporadically happens when fetching flake inputs with `nix`.

### Expected behaviour

Fetching inputs should work

### Screenshots

_No response_

### Relevant log output

_No response_

### Additional context

I'm pretty sure this is related to https://github.com/curl/curl/issues/15725 (fixed in https://github.com/curl/curl/commit/ff5091aa9f73802e894b1cbdf24ab84e103200e2, but unreleased)

I think it would be a good idea to apply this patch until curl `8.12` is released.

Arch Linux went ahead and disabled eventfd support in curl as it was causing issues with pacman: https://gitlab.archlinux.org/archlinux/packaging/packages/curl/-/commit/1963701abfc6e9f20db4052c629fc842413828b2

### System metadata

```
 - system: `"aarch64-linux"`
 - host os: `Linux 6.10.14-linuxkit`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.24.11`
 - nixpkgs: `/nix/store/zd5dgszslv09jzybcpf25gpl12s6r2d9-source`
 ```

### Notify maintainers


---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [X] I assert that this is a bug and not a support request.
- [X] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [X] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/373540
