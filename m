From: "AkinoKaede" <AkinoKaede@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: lima: failed to find lima-guestagent on macOS after 1.1.1
Date: Tue, 24 Jun 2025 15:06:03 +0000
Message-ID: <419596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/419596
X-GitHub-Login: AkinoKaede
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

**Issue: instance fails to start due to missing `lima-guestagent.Linux-aarch64` binary**

When running `limactl start`, the following error occurs:
```
FATA[0000] failed to find "lima-guestagent.Linux-aarch64" binary for "/etc/profiles/per-user/<username>/bin/limactl", attempted [/etc/profiles/per-user/<username>/bin/lima-guestagent.Linux-aarch64 /etc/profiles/per-user/<username>/share/lima/lima-guestagent.Linux-aarch64]
```
Additionally, the directory `/etc/profiles/per-user/<username>/share/lima/` is missing, causing the binary not to be found.

The binary `lima-guestagent.Linux-aarch64` exists in `/nix/store/gpnldgpgrv44h8z3dc199rnz60pxh47f-lima-1.1.1/share/lima/`, but it's not available in the expected path.

### Steps to reproduce

I have configured limactl with the following Nix expression to enable additional guest agents:
```nix
pkgs.lima.override {
   withAdditionalGuestAgents = true;
}
```
However, even after enabling the withAdditionalGuestAgents option, limactl still does not work. The issue persists even if this configuration is not modified, suggesting that the additional guest agents might not be the cause of the problem.
```
❯ limactl start
FATA[0000] failed to find "lima-guestagent.Linux-aarch64" binary for "/etc/profiles/per-user/<username>/bin/limactl", attempted [/etc/profiles/per-user/<username>/bin/lima-guestagent.Linux-aarch64 /etc/profiles/per-user/<username>/share/lima/lima-guestagent.Linux-aarch64

❯ ls /etc/profiles/per-user/<username>/share/lima/
ls: /etc/profiles/per-user/<username>/share/lima/: No such file or directory

❯ ls /nix/store/gpnldgpgrv44h8z3dc199rnz60pxh47f-lima-1.1.1/share/lima
lima-guestagent.Linux-aarch64.gz	lima-guestagent.Linux-ppc64le.gz	lima-guestagent.Linux-s390x.gz		templates
lima-guestagent.Linux-armv7l.gz		lima-guestagent.Linux-riscv64.gz	lima-guestagent.Linux-x86_64.gz

ls /nix/store/4vvp06nrhfpgsgr9hdvxqyn4lv2r287j-lima-additional-guestagents-1.1.1/share/lima
lima-guestagent.Linux-armv7l.gz		lima-guestagent.Linux-riscv64.gz	lima-guestagent.Linux-x86_64.gz
lima-guestagent.Linux-ppc64le.gz	lima-guestagent.Linux-s390x.gz
```
### Expected behaviour

limactl should work without requiring additional guest agents, or at least provide clear documentation on the need for them.

### Screenshots

_No response_

### Relevant log output
```console
FATA[0000] failed to find "lima-guestagent.Linux-aarch64" binary for "/etc/profiles/per-user/<username>/bin/limactl", attempted [/etc/profiles/per-user/<username>/bin/lima-guestagent.Linux-aarch64 /etc/profiles/per-user/<username>/share/lima/lima-guestagent.Linux-aarch64
```
### Additional context

_No response_

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.3.0, macOS 15.3.2`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.28.3`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/store/y7v0nxjrd2bjwqimw5hdy389p8y3kznw-source`

### Are you using nix-darwin?

Yes, I am using nix-darwin.

### Notify maintainers

Related to #415093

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
GitHub: https://github.com/NixOS/nixpkgs/issues/419596
