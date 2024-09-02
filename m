From: "yshui" <yshui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fonts broken for some applications
Date: Mon, 02 Sep 2024 04:02:47 +0000
Message-ID: <338933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/338933
X-GitHub-Login: yshui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

root cause is #324516 removing the `<include />` directive from `fonts.conf`. #338326 (and #338815) attempted at fixing this, but they are incomplete. as they only hot patched the `fonts.conf` installed to `/etc`, but not the one in the output of `fontconfig`, which is used by some packages.

for example:

https://github.com/NixOS/nixpkgs/blob/b79ce4c43f9117b2912e7dbc68ccae4539259dda/pkgs/applications/networking/browsers/vivaldi/default.nix#L114-L115

(just search for `FONTCONFIG_FILE`, there are many more.)

feels wrong to me to hardcode a fonconfig path for the application instead of using `/etc/fonts`.

related: #338908

### Notify maintainers

@teto @K900

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/338933
