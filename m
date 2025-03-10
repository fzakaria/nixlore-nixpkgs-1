From: "tmuehlbacher" <tmuehlbacher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: emacs, (emacs30-nox): emacsPackages no longer visible(?) to emacs
Date: Mon, 10 Mar 2025 22:01:17 +0000
Message-ID: <388829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/388829
X-GitHub-Login: tmuehlbacher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

After upgrading nixos-unstable from e3e32b642a31e6714ec1b712de8c91a3352ce7e1 to 77172a85a0cdca4a9cc2aed74de9bbb14c7c8e43 Emacs will try to install *some* packages that are dependencies to the leaf packages, that I have installed using `emacsWithPackages`.

For example, I have [lsp-mode](https://melpa.org/#/lsp-mode) specified with Nix, and Emacs now tries to download [lsp-docker](https://melpa.org/#/lsp-docker) at runtime.

I notice this because I am running Emacs without network access and hence these packages cannot be downloaded.

These packages are still part of the system closure, Emacs just can't seem to find them anymore.

### Steps to reproduce

For example use something like this:

```nix
    (pkgs.emacs30-nox.pkgs.emacsWithPackages (
      epkgs: with epkgs; [
        lsp-mode # will want lsp-docker among others
        rustic # will want install rust-mode among others
      ]
    ))
```

```console
$ systemd-run --user --service-type=exec --collect --same-dir --property=PrivateNetwork=true --pty --wait --setenv=COLORTERM emacs
```


### Expected behaviour

Emacs finds all the packages in the system closure

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.14.0-rc6, NixOS, 25.05 (Warbler), 25.05.20250310.77172a8`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.91.1
System type: x86_64-linux
Additional system types: aarch64-linux, i686-linux, riscv64-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/tom/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/tom/.nix-profile/etc/xdg/nix/nix.conf:/home/tom/.local/state/nix/profile/etc/xdg/nix/nix.conf:/home/tom/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/tom/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf:/nix/store/33mpkfx3c3071a858hnd0accknhhj346-gnome-settings-daemon-47.2/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/zm68nasdmai8qzgzlb55m10mrl93dzqd-lix-2.91.1/share`
 - nixpkgs: `/etc/nix/inputs/nixpkgs`


### Notify maintainers

@AndersonTorres
@adisbladis
@jwiegley
@lovek323
@matthewbauer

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
GitHub: https://github.com/NixOS/nixpkgs/issues/388829
