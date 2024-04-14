From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Documentation: How to choose between gpl3Only and gpl3Plus, deprecate gpl3
Date: Sun, 14 Apr 2024 10:43:45 +0000
Message-ID: <304000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/304000
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Problem

Packagers often encounter issues determining whether the upstream is using `gpl3Only` or `gpl3Plus`. They are often surprised to find that there is an option called `gpl3` which avoids the difficulty for them, however, `gpl3` is deprecated, but the deprecation is only mentioned here: https://github.com/NixOS/nixpkgs/blob/f32598c9fb112c47d43050a9475327a9c9bc19aa/lib/licenses.nix#L1273-L1311

The same goes for `gpl2` and `agpl3`.

There are also some packagers who know this problem, so they directly write `gpl3`, hoping that reviewers will help them correct it (of course, if no one corrects it, these errors will happily go into Nixpkgs). I need to continually tell contributors that `gpl3` is deprecated, don't use it, and then I need to help them find the correct license, because they can't.

And then because this involves legal issues, everyone will say, "I don't actually know" and then let these discussions end in vain, and the result is that this situation is allowed to continue.

The most problematic part is `14. Revised Versions of this License` of GPL3 (didn't check other versions). This looks related to this question, but I can't figure it what does it actually mean.

## Proposal

1. Document the deprecated licenses again in the license section (easy)
2. Let ofBorg fail for deprecated licenses (maybe add `check-meta-strict` or directly edit `check-meta`?)
3. Document common measures to deal with license issues in license section, such as checking the top of source files, checking other distributions, asking the author, etc. (relatively easy)
4. Document how to deal with upstream with only a GPL `LICENSE` file included.
a. the packager should **always** ask the author.
b. if no version mentioned then `-Plus`, otherwise `-Only`.
c. if no "or any later versions" mentioned then `-Only`, otherwise `-Plus`.
c. let some legal team (do we ever have one?) decide for each case.

## Checklist

- [x] checked [latest Nixpkgs manual] \([source][nixpkgs-source]) and [latest NixOS manual] \([source][nixos-source])
- [x] checked [open documentation issues] for possible duplicates
- [x] checked [open documentation pull requests] for possible solutions

[latest Nixpkgs manual]: https://nixos.org/manual/nixpkgs/unstable/
[latest NixOS manual]: https://nixos.org/manual/nixos/unstable/
[nixpkgs-source]: https://github.com/NixOS/nixpkgs/tree/master/doc
[nixos-source]: https://github.com/NixOS/nixpkgs/tree/master/nixos/doc/manual
[open documentation issues]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+label%3A%229.needs%3A+documentation%22
[open documentation pull requests]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+is%3Apr+label%3A%228.has%3A+documentation%22%2C%226.topic%3A+documentation%22

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/304000
