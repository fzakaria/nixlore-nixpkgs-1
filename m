From: "andrewbaxter" <andrewbaxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: dbus-cplusplus aarch64
Date: Sun, 19 Nov 2023 16:35:40 +0000
Message-ID: <268533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/268533
X-GitHub-Login: andrewbaxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. cross compile dbus-cplusplus from x86_64 to aarch64.

### Build log

https://gist.github.com/andrewbaxter/22b065690b56b4ed5442a24cb9dd15b9

### Additional context

I'm not familiar with automake conventions, but is this caused by
```
CXX = $(CXX_FOR_BUILD)
```
in `tools/Makefile.am`? If I understood correctly, `CXX_FOR_BUILD` is the cross compiler, so the tools are built for the target arch.  However these tools are used on the build system for other parts of the build, so need to be executable on the build system.

I looked around for other patches but couldn't find distros packaging this for arch.  The SF patches list had one patch that went even further here, overriding CXXFLAGS + co in a similar manner.

### Notify maintainers

@cillianderoiste

### Metadata

```
$ nix-shell -p nix-info --run "nix-info -m"
this path will be fetched (0.00 MiB download, 0.00 MiB unpacked):
  /nix/store/kajzlkh8kydmflf8ir8iid9ig0zrd90n-nix-info
copying path '/nix/store/kajzlkh8kydmflf8ir8iid9ig0zrd90n-nix-info' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 6.5.5-arch1-1, Arch Linux, noversion, rolling`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.1`
 - channels(...): `"nixpkgs"`
 - nixpkgs: `/home/.../.nix-defexpr/channels/nixpkgs`
 - ```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/268533
