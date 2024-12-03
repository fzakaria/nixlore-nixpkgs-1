From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Emacs hang in unstable: need to disable XIM
Date: Tue, 03 Dec 2024 13:53:36 +0000
Message-ID: <361457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/361457
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

Since I upgraded NixOs (but not even emacs), I started to experience hangs every 20 seconds on average (during maybe 3-4 seconds), even when running it with `-Q`. After some investigation (thanks Eli Zaretskii on the emacs ML), there is a known emacs bug that make emacs hang when using XIM. From https://github.com/emacs-mirror/emacs/blob/master/etc/PROBLEMS:
```
** Emacs hangs when using XIM

This is due to an old bug in the implementation of the X protocol's
XIM transport: when an input method crashes for some reason, Xlib
cannot recover.  Emacs cannot do anything about this except wait for
input method developers to fix their crashes.  You can work around
these problems by disabling XIM in your X resources:

  Emacs.useXIM: false

[…]

In your ~/.Xresources file, then run

  $ xrdb ~/.Xresources

And restart Emacs.
```I don't know why this started after my upgrade of NixOs, but can't NixOs automatically apply this rule by default, since anyway emacs is not usable with XIM? (note that even if I run wayland, the above helped me to fix it, and I also enabled ibus for x11)

## Steps To Reproduce

Steps to reproduce the behavior:

1. Start `emacs -Q`
2. Experience hangs every few seconds when writing

## Metadata

Bug started after upgrading NixOs (but not emacs) from b8697e57f10292a6165a20f03d2f42920dfaf973 to 4c2fcb090b1f3e5b47eaa7bd33913b574a11e0a0.

## Notify maintainers

@AndersonTorres @jwiegley @lovek323 @matthewbauer @adisbladis

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/361457
