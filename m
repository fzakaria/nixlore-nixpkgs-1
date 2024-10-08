From: "Paktosan" <Paktosan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Misleading Ansible packages
Date: Tue, 08 Oct 2024 20:39:11 +0000
Message-ID: <347343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/347343
X-GitHub-Login: Paktosan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
By their name and version, the `ansible` and `ansible-core` packages suggest, that they install only ansible-core without the community collections when in fact, they do get installed.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install for example `ansible` or `python3.12-ansible-core`
2. Run `ansible-galaxy collection list`
3. Notice that all the community collections are there

### Expected behavior
Have no collections installed.

### Additional context
Ansible comes in two variants, the `ansible-core` version which contains no additional community collections and the `ansible` version which install a lot of additional community collections.
These two variants are versioned differently.
Currently, the ansible packages claim to install version 2.17.4 which suggests installing ansible-core while truly, the ansible community package, version 10, is installed.

### Notify maintainers
There currently seems to be no maintainer.

### Metadata

```console
paktosan@x380-jf ~> nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.53, NixOS, 24.05 (Uakari), 24.05.5518.ecbc1ca8ffd6`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.8`
 - channels(root): `"nixos-24.05"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---

---
GitHub: https://github.com/NixOS/nixpkgs/issues/347343
