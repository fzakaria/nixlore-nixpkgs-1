From: "kuruczgy" <kuruczgy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gtk4: Fails to cross compile
Date: Tue, 13 May 2025 18:23:36 +0000
Message-ID: <406813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/406813
X-GitHub-Login: kuruczgy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

`gtk4` fails to cross compile

### Steps to reproduce

`nix build --impure --expr '(import ./. { localSystem.system = "aarch64-linux"; crossSystem.system = "x86_64-linux"; }).gtk4'`


### Expected behaviour

The build succeeds

### Additional context

The actual package that fails to cross compile is `psqlodbc`, so why am I reporting this for gtk4?

gtk4 did not use to depend on this package, let's see why it depends on it now:
```
$ nix why-depends --derivation .#gtk4 .#psqlodbc
/nix/store/9xww55ql4fmw4k01xgnd6sippjafhdap-gtk4-4.16.12.drv
└───/nix/store/x1ya03iqxzabqlwdvkyq4ibqvvnn64bn-gst-plugins-bad-1.26.0.drv
    └───/nix/store/96wv4x9m4gz4h769gvjbxn4rz2idj9p9-zxing-cpp-2.3.0.drv
        └───/nix/store/i1adwi8mxbamsrhd4h08a33bimns5r1l-zint-2.15.0.drv
            └───/nix/store/w6l46mchbhiijx3ydc46k3vg6wb7kz6g-qtbase-6.9.0.drv
                └───/nix/store/m4m0a2va7wpz8hwvkfrdmd5mb0vpinpk-psqlodbc-17.00.0002.drv
```

It turns out that gtk4 now depends on `qt6.qtbase`. qt6 not cross compiling is a known issue: https://github.com/NixOS/nixpkgs/issues/269756#issuecomment-2525293285

I think the relevant question to ask here is why gtk4 depends on qt6? I don't think it should.

I bisected like so:
```sh
git bisect start
git bisect bad 3a00b4ecf4e8e2635f95882ee968b6290d7e8b7e
git bisect good 2daf4d1bcd9693f481c146400a09a107141da28f
git bisect run sh -c 'nix why-depends --derivation .#gtk4 .#qt6.qtbase 2>&1 | grep "does not depend"'
```

The bad commit appears to be this: 2335f7a0be1cf44e014014f4ff2acc96d5acf8bc. With this commit reverted, the issue seems to be resolved, and gtk4 cross compiles successfully.

The issue appears to be that this commit added `zint` as a dependency, which depends on qt for its GUI, and does not have a separate library output.


### System metadata

 - system: `"aarch64-linux"`
 - host os: `Linux 6.15.0-rc6, NixOS, 25.05 (Warbler), 25.05.20250512.cff5695`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.91.1
System type: aarch64-linux
Additional system types: 
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/user/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/user/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/user/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/user/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/n4lydfq4rwwn192cbvlayc4954241hby-lix-2.91.1/share`
 - nixpkgs: `/nix/store/zb56avj67ccrwvm2czaqiq3yppvf123x-source`



### Notify maintainers

@7c6f434c @bobby285271 @hedning @jtojnar @dasj19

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
GitHub: https://github.com/NixOS/nixpkgs/issues/406813
