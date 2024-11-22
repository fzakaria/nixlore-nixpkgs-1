From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] squeak: fix build
Date: Fri, 22 Nov 2024 14:38:48 +0000
Message-ID: <358156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358156
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes the squeak build for ZHF (https://github.com/NixOS/nixpkgs/issues/352882) by switching to LLVM 17, because LLVM 18 is broken because `clang` doesn't support `-export-dynamic` anymore. It [looks like](https://stackoverflow.com/a/21279573/6605742) `-rdynamic` should work, but I don't quite know how to patch it nicely. Ping @ehmry as the package maintainer.

Build: https://hydra.nixos.org/build/267872600
Broken since the switch to LLVM 18 in https://github.com/nixos/nixpkgs/pull/312981

This is the bi-yearly demo fix for the #ZurichZHF Hackathon! 🎉

## Things done
- [x] Built on `x86_64-linux`
- [x] Ran a squeak image successfully

---

This work is funded by [Tweag](https://tweag.io) and [Antithesis](https://antithesis.com/) :sparkles:

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/358156
base-commit: 14aa5dc39d39f1c91bb02c22610593e9c4a78505
