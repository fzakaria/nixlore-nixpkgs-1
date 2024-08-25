From: "Kamillaova" <Kamillaova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python313FreeThreading
Date: Sun, 25 Aug 2024 16:41:59 +0000
Message-ID: <337293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/337293
X-GitHub-Login: Kamillaova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build `python313FreeThreading`

### Build log
```
rm -f /nix/store/wcgnlp5pk13maqgnxi2i65dnns9m819c-python3-3.13.0rc1/bin/python3-config
(cd /nix/store/wcgnlp5pk13maqgnxi2i65dnns9m819c-python3-3.13.0rc1/bin; ln -s python3.13-config python3-config)
rm -f /nix/store/wcgnlp5pk13maqgnxi2i65dnns9m819c-python3-3.13.0rc1/lib/pkgconfig/python3.pc
(cd /nix/store/wcgnlp5pk13maqgnxi2i65dnns9m819c-python3-3.13.0rc1/lib/pkgconfig; ln -s python-3.13.pc python3.pc)
rm -f /nix/store/wcgnlp5pk13maqgnxi2i65dnns9m819c-python3-3.13.0rc1/lib/pkgconfig/python3-embed.pc
(cd /nix/store/wcgnlp5pk13maqgnxi2i65dnns9m819c-python3-3.13.0rc1/lib/pkgconfig; ln -s python-3.13-embed.pc python3-embed.pc)
rm -f /nix/store/wcgnlp5pk13maqgnxi2i65dnns9m819c-python3-3.13.0rc1/bin/idle3
(cd /nix/store/wcgnlp5pk13maqgnxi2i65dnns9m819c-python3-3.13.0rc1/bin; ln -s idle3.13 idle3)
rm -f /nix/store/wcgnlp5pk13maqgnxi2i65dnns9m819c-python3-3.13.0rc1/bin/pydoc3
(cd /nix/store/wcgnlp5pk13maqgnxi2i65dnns9m819c-python3-3.13.0rc1/bin; ln -s pydoc3.13 pydoc3)
if test "x" != "x" ; then \
        rm -f /nix/store/wcgnlp5pk13maqgnxi2i65dnns9m819c-python3-3.13.0rc1/bin/python3-32; \
        (cd /nix/store/wcgnlp5pk13maqgnxi2i65dnns9m819c-python3-3.13.0rc1/bin; ln -s python3.13-32 python3-32) \
fi
if test "x" != "x" ; then \
        rm -f /nix/store/wcgnlp5pk13maqgnxi2i65dnns9m819c-python3-3.13.0rc1/bin/python3-intel64; \
        (cd /nix/store/wcgnlp5pk13maqgnxi2i65dnns9m819c-python3-3.13.0rc1/bin; ln -s python3.13-intel64 python3-intel64) \
fi
if test "xno" != "xno"  ; then \
        case no in \
                upgrade) ensurepip="--upgrade" ;; \
                install|*) ensurepip="" ;; \
        esac; \
        LD_LIBRARY_PATH=/build/Python-3.13.0rc1 ./python -E -m ensurepip \
                $ensurepip --root=/ ; \
fi
touch: cannot touch '/nix/store/wcgnlp5pk13maqgnxi2i65dnns9m819c-python3-3.13.0rc1/lib/python3.13/test/__init__.py': No such file or directory
```
### Additional context

Tested on aarch64-{darwin,linux}

### Notify maintainers

> This package has no maintainers. If you find it useful, please consider becoming a maintainer!

???

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
user@NixOS ~> nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-linux"`
 - host os: `Linux 6.10.6-orbstack-00249-g92ad2848917c, NixOS, 24.11 (Vicuna), 24.11pre664135.5e0ca22929f3`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.1`
 - channels(root): `"home-manager, nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

user@NixOS ~>
```
```console
user@host ~> nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-darwin"`
 - host os: `Darwin 23.5.0, macOS 14.5`
 - multi-user?: `yes`
 - sandbox: `relaxed`
 - version: `nix-env (Lix, like Nix) 2.90.0`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`

user@host ~>
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/337293
