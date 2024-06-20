From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/29] `lib`: Inherit exported builtins from the respective sub-library
Date: Thu, 20 Jun 2024 17:15:41 +0000
Message-ID: <321302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321302
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

`lib.*` exports a lot of builtins that are also available in sub-libraries, currently in two ways:
1. `lib.attrValues` -> `lib.attrsets.attrValues` -> `builtins.attrValues`
2. `lib.attrNames` -> `builtins.attrNames` and `lib.attrsets.attrNames` -> `builtins.attrNames`

This PR changes all that use 2. to use the approach from 1. instead, because:
- It's more consistent internally
- In case we ever change anything about the exported symbols, it won't lead to inconsistencies where `lib.attrNames` wouldn't be the same as `lib.attrsets.attrNames` anymore

Ping @roberth

## Things done

Tested that all `lib.*` symbols exist:

```
❯ nix repl -f .
Nix 2.22.1
Type :? for help.
Loading installable ''...
Added 21758 variables.
nix-repl> lib.debug.traceSeqN 1 lib null
...
null
```

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/321302
base-commit: a426306755afc17c420612523dfce9fa4190a977
