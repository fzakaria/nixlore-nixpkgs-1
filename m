From: "mitchellh" <mitchellh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: runNixOSTest interactive driver appends "-nographic" on macOS if DISPLAY is not set
Date: Mon, 17 Mar 2025 20:20:38 +0000
Message-ID: <390751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/390751
X-GitHub-Login: mitchellh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

If you create a NixOS test and run it with `driverInteractive`, then the qemu window does not show up on macOS because it is guarded on `DISPLAY` being set:

https://github.com/NixOS/nixpkgs/blob/3d7018571b76c32ee7f1983cce195dc0dadcd3c9/nixos/lib/test-driver/src/test_driver/machine.py#L202-L204

Setting a bogus DISPLAY env var fixes this, but this check probably shouldn't happen at all on macOS.

### Steps to reproduce

Run the simple example here on macOS using a Linux builder: https://nixos.org/manual/nixos/stable/index.html#sec-nixos-tests

### Expected behaviour

The qemu window should show up

### Screenshots

With DISPLAY set to `very-real-i-promise`:

https://github.com/user-attachments/assets/d3740e61-f261-4232-89b0-7910c12fe1b4

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata
```
 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.3.0, macOS 15.3.2`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.18.1`
 - nixpkgs: `/nix/store/z88hhaq46sdqzkm0zas1sn284h7w87k9-source`
```
### Are you using nix-darwin?

Yes, I am using nix-darwin.

### Notify maintainers

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+darwin%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/390751
