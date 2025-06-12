From: "nipsy" <nipsy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: calibre: viewer graphical corruption with 9070 XT
Date: Thu, 12 Jun 2025 20:28:22 +0000
Message-ID: <416244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/416244
X-GitHub-Login: nipsy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

I recently assembled a new system using a 9950X3D and a 9070 XT.  Upon launching calibre for the first time on this new system recently, I noticed that trying to view any of the books in my library resulted in a completely graphically corrupt viewer window.

I tried deleting the various calibre related directories in my home directory under ```~/.config``` and ```~/.local``` and started calibre up from scratch with an entirely new library to try viewing only the quick start guide from a clean baseline, and the graphical corruption persisted.

I've tried the exact NixOS version of calibre on an older all AMD laptop using a Renoir era GPU that does not suffer from this problem at all, so it seems specific to the newer 9070 class GPU's.  I've seen some other issues around this same GPU in Steam (although not to the same degree of graphical corruption -- only frozen screen elements not getting updated).

I'm currently on 6.14.11 and will try 6.15 or newer just as soon as ZFS supports the newer kernels.  My Mesa is currently 25.1.2.  I'm mostly opening this to document it in case other people run into this between now and a possible resolution.

In the meantime, running calibre with all GPU acceleration disabled fixes the problem for now:

```
QTWEBENGINE_CHROMIUM_FLAGS="--disable-gpu" calibre
```

so it's definitely something related to this GPU or the AMD driver stack.  I mention my CPU above specifically because it also has a lesser powered AMD Granite Ridge GPU in it, so it's always possible this is some bad interaction between the discrete and integrated GPU, but I haven't tried to test that specifically.

### Steps to reproduce

Install calibre via whichever method in Nix.  Run calibre and try to open any title in the built-in viewer.  Disabling GPU acceleration entirely or using an alternate viewer (like okular) fixes the issue for now.

### Expected behaviour

The calibre viewer screen should be readable.

### Screenshots

![Image](https://github.com/user-attachments/assets/721b4997-84fb-47f6-8882-e0d72a00e787)

### System metadata

```
# nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.14.11, NixOS, 25.11 (Xantusia), 25.11.20250607.3e3afe5`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/syvnmj3hhckkbncm94kfkbl76qsdqqj3-source`
```

### Notify maintainers

@pSub  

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
GitHub: https://github.com/NixOS/nixpkgs/issues/416244
