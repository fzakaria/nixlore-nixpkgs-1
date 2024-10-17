From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Documentation: nixfmt error shows an invalid command
Date: Thu, 17 Oct 2024 23:11:51 +0000
Message-ID: <349424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/349424
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Problem

When some change [fails the formatting rules](https://github.com/NixOS/nixpkgs/actions/runs/11361780921/job/31602219282?pr=348978#step:7:51), the error says:
```
Some new/changed Nix files are not properly formatted
Please go to the Nixpkgs root directory, run `nix-shell`, then:
nixfmt 'pkgs/development/interpreters/gauche/boot.nix'
If you're having trouble, please ping @NixOS/nix-formatting
```
But running nix-shell in root is not possible:
```
$ nix-shell
error:
       … while calling the 'throw' builtin

         at /Users/viraptor/src/nixpkgs/pkgs/top-level/all-packages.nix:106:36:

          105|   ### Evaluating the entire Nixpkgs naively will fail, make failure fast
          106|   AAAAAASomeThingsFailToEvaluate = throw ''
...
```

## Proposal

Fix the error message to be possible to run.

@NixOS/nix-formatting 

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/349424
