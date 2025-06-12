From: "theEpicjosh" <theEpicjosh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: biglybt: GUI could not be loaded
Date: Thu, 12 Jun 2025 17:13:17 +0000
Message-ID: <416199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/416199
X-GitHub-Login: theEpicjosh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

I run GNOME 48.1 Wayland.

I have installed the package `biglybt` by putting it in `configuration.nix`. It may also be worth noting that I have a `flake.nix` setup as well.
When I run the program, I get this error:

```
GUI could not be loaded. No GTK3 found. java.lang.UnsatisfiedLinkError: Could not load SWT library. Reasons:
no swt-pi4-gtk-4962r3 in java.library.path: /nix/store/5i0b9r6nnr158jwmgdxn2rrxdzgk3g7k-biglybt-3.8.0.0/share/biglybt
no swt-pi4-gtk in java.library.path: /nix/store/5i0b9r6nnr158jwmgdxn2rrxdzgk3g7k-biglybt-3.8.0.0/share/biglybt
no swt-pi4 in java.library.path: /nix/store/5i0b9r6nnr158jwmgdxn2rrxdzgk3g7k-biglybt-3.8.0.0/share/biglybt
Can't load library: /home/josh/.swt/lib/linux/x86_64/libswt-pi4-gtk-4962r3.so
Can't load library: /home/josh/.swt/lib/linux/x86_64/libswt-pi4-gtk.so
Can't load library: /home/josh/.swt/lib/linux/x86_64/libswt-pi4.so

Launch in console mode instead?
```

I have tried installing packages `gtk`, `gtk3`, and `swt`, to which none of these fixed the issue. Thus, I believe because the package itself didn't install all the dependencies needed in order for the program to run (or in this case to show a GUI), this may be a package issue.

### Steps to reproduce

1. I add `biglybt` into `users.users.josh.packages` (because my home folder is titled `josh`)
2. Because I am running a flake, I run `sudo nixos-rebuild switch --flake .`
3. When I open the program I get the error listed above.

To note, yes. Console version should work, as I have tried it and it looks normal. However, not only is it easier to use BiglyBT with a GUI, but I would consider it necessary.

### Expected behaviour

The program would start with no problem (GUI would load)

### Screenshots

![Image](https://github.com/user-attachments/assets/8a3b881c-f63e-44e4-a322-7d1f0e66b415)
_Error received upon starting the program_

### Additional context

Thank you.

### System metadata

```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.32, NixOS, 25.11 (Xantusia), 25.11.20250607.3e3afe5`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - channels(root): `"home-manager, nixos-24.11, nixpkgs"`
 - nixpkgs: `/nix/store/syvnmj3hhckkbncm94kfkbl76qsdqqj3-source`
```

### Notify maintainers

@raspher 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/416199
