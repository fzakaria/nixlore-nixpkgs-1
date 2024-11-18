From: "rypervenche" <rypervenche@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Locale translations don't work in wine/winecfg
Date: Mon, 18 Nov 2024 03:38:51 +0000
Message-ID: <356859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/356859
X-GitHub-Login: rypervenche
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

Wine does not use translations for non-English locales.

## Steps To Reproduce

Steps to reproduce the behavior:

1. Set a supported locale as default locale, like: `i18n.defaultLocale = "fr_FR.UTF-8";` (or add to `i18n.supportedLocales`)
2. Add [wineWowPackages.staging](https://search.nixos.org/packages?channel=unstable&from=0&size=50&sort=relevance&type=packages&query=wine) to your systemPackages and rebuild (I'm using from unstable branch)
3. Run `LANG="fr_FR.UTF-8" winecfg`

## Expected behavior

The configuration window that pops up should be completely translated into French.

## Screenshots

## Additional context

I've tested this in other distros and it works fine there.

While doing a strace I also noticed that winecfg was trying to access a translation for glibc in any of the following directories:
```
/nix/store/kpy2cyd05vdr6j1h200av81fnlxl1jw0-glibc-2.39-52/share/locale/fr_FR.UTF-8/LC_MESSAGES/libc.mo
/nix/store/kpy2cyd05vdr6j1h200av81fnlxl1jw0-glibc-2.39-52/share/locale/fr_FR.utf8/LC_MESSAGES/libc.mo
/nix/store/kpy2cyd05vdr6j1h200av81fnlxl1jw0-glibc-2.39-52/share/locale/fr_FR/LC_MESSAGES/libc.mo
/nix/store/kpy2cyd05vdr6j1h200av81fnlxl1jw0-glibc-2.39-52/share/locale/fr.UTF-8/LC_MESSAGES/libc.mo
/nix/store/kpy2cyd05vdr6j1h200av81fnlxl1jw0-glibc-2.39-52/share/locale/fr.utf8/LC_MESSAGES/libc.mo
/nix/store/kpy2cyd05vdr6j1h200av81fnlxl1jw0-glibc-2.39-52/share/locale/fr/LC_MESSAGES/libc.mo
```
The only one that exists for me, `/nix/store/kpy2cyd05vdr6j1h200av81fnlxl1jw0-glibc-2.39-52/share/locale/fr/LC_MESSAGES`, has nothing in the folder.

## Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.61, NixOS, 24.05 (Uakari), 24.05.20241115.c21b779`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.8`
 - channels(root): `"nixos-24.05, nixos-unstable"`
 - nixpkgs: `/nix/store/6c854cx4cj43mpdm65yfgkcn8b259hvb-source`

## Notify maintainers

@avnik @raskin @bendlas @jmc-figueira @reckenrode
---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/356859
