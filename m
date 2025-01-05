From: "peat-psuwit" <peat-psuwit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Update_request:_gupnp-igd_1.2.0_=E2=86=92_1.6.0_(or_provide_sep?= =?utf-8?q?arated_package),_and_make_libnice_use_it?=
Date: Sun, 05 Jan 2025 21:35:08 +0000
Message-ID: <371265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/371265
X-GitHub-Login: peat-psuwit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, I'm developing an application which uses gst-plugins-bad's `webrtcbin`, which in turn uses libnice, which in turn uses gupnp-igd. Now, the thing is gupnp-igd 1.2.0 ultimately pulls in libsoup2.4 into the process, while pretty much the rest of GStreamer has migrated to libsoup3. This, of course, is broken.

However from a research it seems like updating this package is not simple, as commit e11af6c7563f ("gupnp-igd: freeze updates") says that "1.6.0 has a different API version". So maybe we have to provide 2 packages. Except that 1.6.0 is already 2 years by this point, so it's probably a better idea to move on anyway.

From a quick search, gupnp-igd is used by 3 packages, 2 of which are libraries. And of course one of which is libnice which is used by gst-plugins-bad and in turn a significant number of package. A scary part of it is that there might be transitive dependencies which still use libsoup2.4 and could break from this change.

(As luck would have it, just before I submit the issue, I've found a package which explicitly require libsoup_2_4 in addition to libnice.) https://github.com/NixOS/nixpkgs/blob/b70d8b20e7b1b8f4ca95e8c5630eb1e9b62d90ed/pkgs/by-name/te/telepathy-gabble/package.nix#L13-L14

I which Nix has a way to detect when 2 libraries are not supposed to be in the same closure or something. Or such thing already exists and I've not stumbled upon it yet.

## Package Information

- Package name: gupnp-igd
- Latest released version: 1.6.0
- Current version on the unstable channel: 1.2.0
- Current version on the stable/release channel: 1.2.0

## Checklist

- [x] Checked the [nixpkgs pull requests](https://github.com/NixOS/nixpkgs/pulls)
  - https://github.com/NixOS/nixpkgs/pull/248622 seems to be an attempt at this. However, for some reason it has been closed without merging.

## Notify maintainers

- @jtojnar (last person who touched the package and put the version freeze in place)
- @fabianhjr (the author of the closed PR mentioned above)

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/371265
