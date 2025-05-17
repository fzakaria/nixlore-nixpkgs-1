From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: directx-shader-compiler: libdxil.so is missing
Date: Sat, 17 May 2025 02:02:44 +0000
Message-ID: <407788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/407788
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

`directx-shader-compiler` does not include `libdxil.so`, this is needed for building [UnleashedRecomp](https://github.com/hedge-dev/UnleashedRecomp)/[XenosRecomp](https://github.com/hedge-dev/XenosRecomp).

Nixpkgs explicitly installs `libdxcompiler.so`, omitting `libdxil.so` completely.

https://github.com/NixOS/nixpkgs/blob/adaa24fbf46737f3f1b5497bf64bae750f82942e/pkgs/tools/graphics/directx-shader-compiler/default.nix#L49

For comparison, the Arch package does include `libdxil.so` as they install everything under `lib/*` ([`PKGBUILD`](https://gitlab.archlinux.org/archlinux/packaging/packages/directx-shader-compiler/-/blob/4a9b0000f32d41a1cedeed4d9da838b9b23331f8/PKGBUILD#L63)), but there are no other distros including it (from a cursory search on [pkgs.org](https://pkgs.org)).

### Steps to reproduce
```console
$ nix repl -f "<nixpkgs>"
Lix 2.94.0-dev-pre20250516-a7634f8
Type :? for help.
Loading installable ''...
Added 24658 variables.
nix-repl> :b directx-shader-compiler

This derivation produced the following outputs:
  dev -> /nix/store/vhnfqb67z6drz97x3w8asmg3ab79i1zh-directx-shader-compiler-1.8.2502-dev
  out -> /nix/store/5mwgxxwzn93vkyn48fxf3968lp9wlvwl-directx-shader-compiler-1.8.2502

nix-repl> 

$ tree /nix/store/5mwgxxwzn93vkyn48fxf3968lp9wlvwl-directx-shader-compiler-1.8.2502
/nix/store/5mwgxxwzn93vkyn48fxf3968lp9wlvwl-directx-shader-compiler-1.8.2502
├── bin
│   ├── dxc -> dxc-3.7
│   └── dxc-3.7
└── lib
    └── libdxcompiler.so

3 directories, 3 files
```
### Expected behaviour

`libdxil.so` to be included in `directx-shader-compiler`

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.14.6, NixOS, 25.05 (Warbler), 25.05.20250513.adaa24f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.94.0-dev-pre20250516-a7634f8
System type: x86_64-linux
Additional system types: aarch64-linux, i686-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/federico/.config/nix/nix.conf:/nix/store/8vahlw3wjzkb0dj9k351hk6ijh6hi7px-plasma-workspace-6.3.5/etc/xdg/nix/nix.conf:/nix/store/68y8aq8mpdrqa65njrj6kydbdryvi6jv-kglobalacceld-6.3.5/etc/xdg/nix/nix.conf:/nix/store/4p69kgz83gkwns8g3046j1apbsfvnw29-baloo-6.14.0/etc/xdg/nix/nix.conf:/home/federico/.config/kdedefaults/nix/nix.conf:/nix/store/8vahlw3wjzkb0dj9k351hk6ijh6hi7px-plasma-workspace-6.3.5/etc/xdg/nix/nix.conf:/nix/store/68y8aq8mpdrqa65njrj6kydbdryvi6jv-kglobalacceld-6.3.5/etc/xdg/nix/nix.conf:/nix/store/4p69kgz83gkwns8g3046j1apbsfvnw29-baloo-6.14.0/etc/xdg/nix/nix.conf:/home/federico/.config/kdedefaults/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/federico/.local/share/flatpak/exports/etc/xdg/nix/nix.conf:/var/lib/flatpak/exports/etc/xdg/nix/nix.conf:/home/federico/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/federico/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/federico/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/zbklgg7b81nz1prgl6cpyfdmaacvvhqw-lix-2.94.0-dev-pre20250516-a7634f8/share`
 - nixpkgs: `/nix/store/x9wnkly3k1gkq580m90jjn32q9f05q2v-source`

### Notify maintainers

@Flakebi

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
GitHub: https://github.com/NixOS/nixpkgs/issues/407788
