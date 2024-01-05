From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Tracking issue: trivialBuild should retire in favor of melpaBuild
Date: Fri, 05 Jan 2024 13:06:30 +0000
Message-ID: <278925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/278925
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

According to @jian-lin the `trivialBuild` function has some problems that make it a bad fit for Emacs ecosystem in Nixpkgs. 

In packages made via `trivialBuild`:

- The builtin package manager package.el will not activate it at the Emacs' startup
  - autoloaded commands does not work out-of-the-box, requiring bolierplate code like ` (require 'foo-autoloads)`
  - info manual becomes inaccessible via`M-x info`
- its package dir is [not searched](https://github.com/emacs-mirror/emacs/blob/310ed338c195c755b11e0c62bde9629797b644c8/lisp/emacs-lisp/package.el#L738) by Emacs
- it does not contain a [foo-pkg.el](https://github.com/emacs-mirror/emacs/blob/310ed338c195c755b11e0c62bde9629797b644c8/lisp/emacs-lisp/package.el#L717) file

References:
- https://github.com/NixOS/nixpkgs/pull/278201#discussion_r1441301238

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/278925
