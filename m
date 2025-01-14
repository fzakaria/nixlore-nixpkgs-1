From: "j-baker" <j-baker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ca-derivations/linux: built kernel not bootable
Date: Tue, 14 Jan 2025 22:35:39 +0000
Message-ID: <373871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/373871
X-GitHub-Login: j-baker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (24.11)

### Describe the bug

I'm finding that when I turn on ca-derivations for my whole system, the resulting kernel image isn't bootable. I get a message saying 'Failed to decompress kernel' on boot. Digging in, this comes from the efi stub, and is basically the routine that decompresses the kernel before executing it. I find that I can still decompress the offending kernels and initrds using the 'decompress-vmlinux' from linux-scripts, so it's not immediately clear what's wrong, but I'm basically wondering if the part of the ca derivations where the output gets modified is breaking the integrity of some part of the linux kernel decompression routine.

### Steps to reproduce

enable ca derivations for nixos system, it will no longer be bootable

### Expected behaviour

still boots

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.8, NixOS, 24.11 (Vicuna), 24.11.20250106.3f0a8ac`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.11`
 - nixpkgs: `/nix/store/fz4h8yz3qr83p6cfhisgj02knjqg6nxs-source`

### Notify maintainers


---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

I presume this is really for the ca-derivations maintainers.

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/373871
