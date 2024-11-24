From: "Sw3d15h-F1s4" <Sw3d15h-F1s4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: octavePackages.statistics
Date: Sun, 24 Nov 2024 18:02:27 +0000
Message-ID: <358778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/358778
X-GitHub-Login: Sw3d15h-F1s4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Steps To Reproduce

Steps to reproduce the behavior:

1. Include `octave` in your `environment.systemPackages`
2. Include the `octavePackages.statistics` packages as follows:
```nix
(octaveFull.withPackages (ps: with ps; [
  statistics
  symbolic  # <- in this case this package works, just for reference
]))
```
## Build log

Build Log
```
octave-9.2.0-env> Use of uninitialized value in split at /nix/store/8mmriia5njgp50pxncfc8qc6ncdxgmlj-texinfo-7.1.1/share/texinfo/Texinfo/Translations.pm line 86.
octave-9.2.0-env> Can't exec "locale": No such file or directory at /nix/store/8mmriia5njgp50pxncfc8qc6ncdxgmlj-texinfo-7.1.1/share/texinfo/Texinfo/Translations.pm line 86.
```
This infinitely repeats, I left it for about a minute and it didn't stop.

## Additional context

the build never finishes, rather it just infintely loops spitting the same two log lines out.

## Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.62, NixOS, 25.05 (Warbler), 25.05.20241119.23e89b7`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.10`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/c9wv7i0af6mysmy65x6nvyfw5izzxv4g-source`

## Notify maintainers

@KarlJoad
---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/358778
