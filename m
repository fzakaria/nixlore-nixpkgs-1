From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] bash: Make interactive by default
Date: Tue, 04 Feb 2025 16:02:18 +0000
Message-ID: <379368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379368
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a continuation of @Artturin's https://github.com/NixOS/nixpkgs/pull/151227, which I only saw after I was done with this one :sweat_smile:

---

The status quo of `bash` not being interactive is frustrating for many users, because trying to use it interactively is just messed up, and `bashInteractive` is not intuitive and barely discoverable.

This was brought to my (and many others) attention by @stahnma in his [talk at CfgMgmtCamp 2025](https://cfp.cfgmgmtcamp.org/ghent2025/talk/YUVUTN/), where he highlighted this as one of the frustrations he ran into when learning Nix.

Why this is fine to change:

- No reason for not making interactive the default was given in the original commit (6c6ff6f36ff26932aa730875bd237c8e37210f0e), but probably it was due to the increase in closure size

- The closure size only increases by 6.9MiB (19.5%) today, with the added dependency on the store paths for readline and ncurses, which are needed on systems in almost all cases anyways. Even `systemd-minimal` includes them

- If somebody really needs to get a more minimal system without those paths, they can use the newly-introduced `bashNonInteractive` instead now

- Though to apply it consistently, they'll need to do that in an overlay like

  ```nix
  final: prev: {
    bash = self.bashNonInteractive;
  }
  ```
  Or alternatively using the `system.replaceDependencies.replacements` NixOS option approach.

While there's also other such `*Interactive` packages that could use the same treatment, `bash` is a great start.

This was already attempted before in <https://github.com/NixOS/nixpkgs/pull/151227>, but was not continued for unknown reason.

To avoid stdenv becoming bigger, all uses of bash in the (working) stdenv's are changed to the explicitly non-interactive version here.

This commit will however still cause a mass rebuild for all packages (and reverse deps) making use of the default bash.

In addition to this main change I've also done a minor bash cleanup in the first commit.

Closes https://github.com/NixOS/nixpkgs/pull/151227

## Things done

- [x] Check that the main `stdenv`'s don't change (linux, darwin, freebsd, cross)

---

This work is funded by [Tweag](https://tweag.io) and [Antithesis](https://antithesis.com/) :sparkles:

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/379368
base-commit: 0eb1378c307770496022af8c1b21b74dd4cca46f
