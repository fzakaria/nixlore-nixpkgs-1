From: "lolbinarycat" <lolbinarycat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Documentation: style guide for use of `with`
Date: Thu, 29 Feb 2024 23:52:08 +0000
Message-ID: <292468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/292468
X-GitHub-Login: lolbinarycat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Problem

i see a lot of `license = with licenses; [ mit ]` in PRs recently.

compared to the simpler `license = licenses.mit`, this is both longer and more syntactically complex, taking longer to read for humans, and possibly longer to evaluate too.

## Proposal
this should be avoided for single-license packages (which is most of them).

this would not apply to `meta.maintainers`, for the following reason:
* it is more likely to have multiple values
* it is much more likely to have extra values added in the future.
* `maintainers` is plural, which implies a list

i would be willing to write this into `pkgs/README.md` but i'm not going to open a PR until i've gotten some feedback, it wouldn't make sense for me to single-handedly decide what the best practice is.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/292468
