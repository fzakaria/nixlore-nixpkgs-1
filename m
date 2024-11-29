From: "hasufell" <hasufell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: After multi-user install every command fails with `SSL connect error (35)`
Date: Fri, 29 Nov 2024 05:23:23 +0000
Message-ID: <360050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/360050
X-GitHub-Login: hasufell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

On a multi-user install, every nix command throws SSL connect errors when trying to fetch from the cache. A single user install works fine.
```
$ nix-shell -p nix-info --run "nix-info -m"
warning: error: unable to download 'https://cache.nixos.org/6c7dwicl4jn20bg2zh0sbkpnlfpplsh8.narinfo': SSL connect error (35) OpenSSL/3.0.14: error:16000069:STORE routines::unregistered scheme; retrying in 315 ms
warning: error: unable to download 'https://cache.nixos.org/gw0swsnbfk9l8d1il70psm8b3r5m33jv.narinfo': SSL connect error (35) OpenSSL/3.0.14: error:16000069:STORE routines::unregistered scheme; retrying in 281 ms
warning: error: unable to download 'https://cache.nixos.org/126zbg10gjaxgs1kxz69h05ai95266cg.narinfo': SSL connect error (35) OpenSSL/3.0.14: error:16000069:STORE routines::unregistered scheme; retrying in 278 ms
warning: error: unable to download 'https://cache.nixos.org/0irlcqx2n3qm6b1pc9rsd2i8qpvcccaj.narinfo': SSL connect error (35) OpenSSL/3.0.14: error:16000069:STORE routines::unregistered scheme; retrying in 276 ms
warning: error: unable to download 'https://cache.nixos.org/6c7dwicl4jn20bg2zh0sbkpnlfpplsh8.narinfo': SSL connect error (35) OpenSSL/3.0.14: error:16000069:STORE routines::unregistered scheme; retrying in 639 ms
warning: error: unable to download 'https://cache.nixos.org/gw0swsnbfk9l8d1il70psm8b3r5m33jv.narinfo': SSL connect error (35) OpenSSL/3.0.14: error:16000069:STORE routines::unregistered scheme; retrying in 628 ms
warning: error: unable to download 'https://cache.nixos.org/126zbg10gjaxgs1kxz69h05ai95266cg.narinfo': SSL connect error (35) OpenSSL/3.0.14: error:16000069:STORE routines::unregistered scheme; retrying in 555 ms
warning: error: unable to download 'https://cache.nixos.org/0irlcqx2n3qm6b1pc9rsd2i8qpvcccaj.narinfo': SSL connect error (35) OpenSSL/3.0.14: error:16000069:STORE routines::unregistered scheme; retrying in 705 ms
warning: error: unable to download 'https://cache.nixos.org/6c7dwicl4jn20bg2zh0sbkpnlfpplsh8.narinfo': SSL connect error (35) OpenSSL/3.0.14: error:16000069:STORE routines::unregistered scheme; retrying in 1318 ms
warning: error: unable to download 'https://cache.nixos.org/gw0swsnbfk9l8d1il70psm8b3r5m33jv.narinfo': SSL connect error (35) OpenSSL/3.0.14: error:16000069:STORE routines::unregistered scheme; retrying in 1265 ms
warning: error: unable to download 'https://cache.nixos.org/126zbg10gjaxgs1kxz69h05ai95266cg.narinfo': SSL connect error (35) OpenSSL/3.0.14: error:16000069:STORE routines::unregistered scheme; retrying in 1088 ms
warning: error: unable to download 'https://cache.nixos.org/0irlcqx2n3qm6b1pc9rsd2i8qpvcccaj.narinfo': SSL connect error (35) OpenSSL/3.0.14: error:16000069:STORE routines::unregistered scheme; retrying in 1040 ms
warning: error: unable to download 'https://cache.nixos.org/126zbg10gjaxgs1kxz69h05ai95266cg.narinfo': SSL connect error (35) OpenSSL/3.0.14: error:16000069:STORE routines::unregistered scheme; retrying in 2522 ms
warning: error: unable to download 'https://cache.nixos.org/6c7dwicl4jn20bg2zh0sbkpnlfpplsh8.narinfo': SSL connect error (35) OpenSSL/3.0.14: error:16000069:STORE routines::unregistered scheme; retrying in 2736 ms
warning: error: unable to download 'https://cache.nixos.org/gw0swsnbfk9l8d1il70psm8b3r5m33jv.narinfo': SSL connect error (35) OpenSSL/3.0.14: error:16000069:STORE routines::unregistered scheme; retrying in 2204 ms
warning: error: unable to download 'https://cache.nixos.org/0irlcqx2n3qm6b1pc9rsd2i8qpvcccaj.narinfo': SSL connect error (35) OpenSSL/3.0.14: error:16000069:STORE routines::unregistered scheme; retrying in 2638 ms
error: Nix daemon disconnected unexpectedly (maybe it crashed?)
```
## Steps To Reproduce

Steps to reproduce the behavior:

1. `sh <(curl -L https://nixos.org/nix/install) --daemon`
2. start a new shell
3. `nix-shell -p nix-info --run "nix-info -m"`

## Expected behavior

Nix commands that fetch from the cache work.

## Screenshots

![Screenshot_2024-11-29_13-19-23](https://github.com/user-attachments/assets/e64e5263-1f8d-4f79-9cbb-b52e97d12ce3)

![Screenshot_2024-11-29_13-20-04](https://github.com/user-attachments/assets/a9e1e1d1-5153-4f81-8eff-41f96d07e72f)

## Additional context

Nix was installed previously (also as multi-user). Due to a broken store, nix was uninstalled first according to the instructions at https://nix.dev/manual/nix/2.18/installation/uninstall.

The system is OpenSUSE Tumbleweed.

A single-user install works:
```
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.11.8-1-default, openSUSE Tumbleweed, noversion, nobuild`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.25.2`
 - nixpkgs: `/home/hasufell/.nix-defexpr/channels/nixpkgs`
```
## Metadata

Not possible to retrieve metadata.

## Notify maintainers

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/360050
