From: "Sparkway" <Sparkway@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: virt-v2v: missing dependency libnbd
Date: Mon, 28 Apr 2025 07:14:40 +0000
Message-ID: <402462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/402462
X-GitHub-Login: Sparkway
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

Hello,
virt-v2v can't convert ova files to qcow2 files because `nbdinfo` and `nbdcopy` are absent.
These packages are supplied with `libnbd`.

### Steps to reproduce

Try to convert an ova to qcow2 file :
sudo virt-v2v -v -i ova ova-file.ova -o libvirt -of qcow2 -os default -n default

### Expected behaviour

The conversion is successfull

### Screenshots

_No response_

### Relevant log output

```console
[  33.1] Copying disk 1/1
nbdinfo --content 'nbd+unix:///?socket=/tmp/v2v.wBDJ2R/in0' ||:
/bin/sh: ligne 1: nbdinfo : commande introuvable
nbdinfo --no-content 'nbd+unix:///?socket=/tmp/v2v.wBDJ2R/out0' ||:
/bin/sh: ligne 1: nbdinfo : commande introuvable
info: input disk 1/1:

info: output disk 1/1:

nbdcopy: executable not found
.virt-v2v-wrapped: error: nbdcopy command failed, see earlier error 
messages

If reporting bugs, run .virt-v2v-wrapped with debugging enabled and include 
the complete output:

  .virt-v2v-wrapped -v -x [...]
```

### Additional context

I tried to add `libnbd` to the list of packages installed but i have the same error. 

### System metadata

- system: `"x86_64-linux"`
- host os: `Linux 6.14.3-cachyos, NixOS, 25.05 (Warbler), 25.05.20250424.f771eb4`
- multi-user?: `yes`
- sandbox: `yes`
- version: `nix-env (Nix) 2.28.2`
- nixpkgs: `/nix/store/707m8gfbdyxhg1sgkiw5x9zh84ya012r-source`

### Notify maintainers

@lukts30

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
GitHub: https://github.com/NixOS/nixpkgs/issues/402462
