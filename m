From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] doc: Prevent evaluation warnings
Date: Thu, 18 Jul 2024 21:39:19 +0000
Message-ID: <328269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328269
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Building the manual using `nix-build doc` previously gave a bunch of warnings because it inspects `lib` to figure out where all the symbols are. This relates to https://github.com/nix-community/nixdoc/issues/128.

This is not great, because these warnings are not something that can be fixed by the caller, so anybody that depends on the manual build will see them for every evaluation (e.g. as reported [here](https://discourse.nixos.org/t/suppress-warnings-for-a-derivation/49271/3)).

This PR solves this by moving the step of figuring out where the symbols are to a Nix evaluation inside a derivation instead, such that the warnings only trigger during build time, and the result of it can be cached too.

## Things done
- Successfully ran `nix-build doc` on `x86_64-linux`

---

This work is sponsored by [Antithesis](https://antithesis.com/) :sparkles:

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/328269
base-commit: a950d8681fa6efe055169fc9d3a8178111f69236
