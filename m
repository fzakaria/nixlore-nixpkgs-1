From: "reedrw" <reedrw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: chromium/electron: animated PNGs flickering
Date: Fri, 15 Dec 2023 02:38:29 +0000
Message-ID: <274350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/274350
X-GitHub-Login: reedrw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The [apng patch](https://github.com/NixOS/nixpkgs/blob/21e3645a9c6f1fbce6ed699d86ab9b966ce31a9e/pkgs/development/libraries/libpng/default.nix#L10) for libpng is known to cause animated PNGs to flicker in Chromium, and (by extension) any app which uses Electron such as [webcord](https://github.com/NixOS/nixpkgs/blob/43edc0969821403465e12b2a2712a4b45e53fde4/pkgs/applications/networking/instant-messengers/webcord/default.nix#L9) and [vesktop](https://github.com/NixOS/nixpkgs/blob/43edc0969821403465e12b2a2712a4b45e53fde4/pkgs/by-name/ve/vesktop/package.nix#L11) (where the problem is much more noticeable since stickers on Discord are often animated PNGs, which is how I discovered this). Chromium itself includes a [hack](https://bugs.chromium.org/p/chromium/issues/detail?id=752403#c11), which allows APNGs to be rendered properly with an unpatched libpng. The issue does not occur when Chromium or Electron is built against an unpatched libpng.

[Debian](https://bugs.chromium.org/p/chromium/issues/detail?id=1142228), [Arch](https://bugs.chromium.org/p/chromium/issues/detail?id=752403#c11), and [Gentoo](https://bugs.gentoo.org/824018) previously included this patch with their libpng packages, but (I think) removed them for this reason. Chromium definitely doesn't need this patch in any case, since it breaks things there.

Edit: It looks like Chromium is [already](https://github.com/NixOS/nixpkgs/blob/0ed60bbcd1b043431958f004c29cb0f01ebd9004/pkgs/applications/networking/browsers/chromium/common.nix#L210) supposed to be built against an unpatched libpng, so I'm not sure where it's still getting the patched version from, but using an overlay to disable the patch causes it to be fixed.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Open http://littlesvr.ca/apng/gif_apng_webp1.html in Chromium
2. Notice the animated PNG flickering

### Expected behavior
A clear and concise description of what you expected to happen.
The PNG should not flicker.

### Screenshots

https://github.com/NixOS/nixpkgs/assets/21069876/9c5404b3-72c1-496e-b60c-0ed68bc72a7c

### Notify maintainers
@primeos @squalus @vcunat @yu-re-ka

### Metadata
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.6, NixOS, 23.11 (Tapir), 23.11.20231212.cf28ee2`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `""`
 - nixpkgs: `/nix/store/dg2g5qwvs36dhfqj9khx4sfv0klwl9f0-source`

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/274350
