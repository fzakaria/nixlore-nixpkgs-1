From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] `lib.fileset`: Lazier path existence check
Date: Sun, 12 Nov 2023 19:32:14 +0000
Message-ID: <267091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267091
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes
Allows things like `difference ./. ./a` even if `./a` doesn't exist.
Another case that's now doable is `intersection ./a (union ./a ./b)` even if `./b` doesn't exist.

This is an alternative to https://github.com/NixOS/nixpkgs/pull/265964 that doesn't require a new function and is more transparent to the user.

It's not perfect however, because `difference ./. (difference ./a ./a/b)`
doesn't give an error anymore if `./a/b` doesn't exist. We can maybe consider this an edge case. This could be fixed in the future, but would need a non-trivial change to the internal representation.

More problematic however is that you aren't protected against typos in the negative argument anymore: If you want to remove `./secret`, but you write `difference ./. ./sercet` instead, it would just fail silently and import the path into the store! This is making me think that we maybe shouldn't do this.

This work is sponsored by [Antithesis](https://antithesis.com/) :sparkles:

## Things done
- [x] Extended tests
- [x] Updated documentation
- [x] Clean and commented code

---
GitHub: https://github.com/NixOS/nixpkgs/pull/267091
base-commit: 599fefe03acaed5bfe6e2e76e03590546014b295
