From: "Zentheon" <Zentheon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: UKMM: failed to create directory (permission denied)
Date: Thu, 19 Jun 2025 00:09:15 +0000
Message-ID: <418002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/418002
X-GitHub-Login: Zentheon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

When attempting to launch UKMM it returns the error "failed to create directory `/home/zetheon/.local/share/ukmm/wiiu/profiles/Default`"

### Steps to reproduce

1. Install UKMM on NixOS
2. Attempt to launch (`ukmm` in terminal)
3. "failed to create directory" error

### Expected behaviour

UKMM is able to write to ~/.local/share

### Screenshots

_No response_

### Relevant log output

```console
> ukmm

thread 'main' panicked at src/gui.rs:274:45:
called `Result::unwrap()` on an `Err` value: Failed to initialize mod manager at `crates/uk-manager/src/core.rs@21:44`

Caused by:
    0: failed to create directory `/home/zetheon/.local/share/ukmm/wiiu/profiles/Default`
    1: Permission denied (os error 13)
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
An unrecoverable error occured. Error details: called `Result::unwrap()` on an `Err` value: Failed to initialize mod manager at `crates/uk-manager/src/core.rs@21:44`

Caused by:
    0: failed to create directory `/home/zetheon/.local/share/ukmm/wiiu/profiles/Default`
    1: Permission denied (os error 13)
```

### Additional context

Same result happens when running the generic Linux binary from https://github.com/NiceneNerd/ukmm using `steam-run ukmm`

The program launches fine when running as root, which is obviously sub-optimal

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.15.2, NixOS, 25.05 (Warbler), 25.05.20250615.6c64dab`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - channels(root): `"nixos-25.05"`
 - nixpkgs: `/nix/store/2dxcfxs68pbrvhr2ygh1clwnwg692k1f-source`

### Notify maintainers

@kira-bruneau 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/418002
