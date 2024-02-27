From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] lib.fileset: Fix tests on Darwin, more POSIX
Date: Tue, 27 Feb 2024 22:45:53 +0000
Message-ID: <291933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291933
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

This was found when trying to [run the fileset tests on Darwin](https://github.com/NixOS/nix/pull/9546#issuecomment-1967409445), which mysteriously fail:

    test case at lib/fileset/tests.sh:342 failed: toSource { root = "/nix/store/foobar"; fileset = ./.; } should have errored with this regex pattern:

    .fileset.toSource: `root` \(/nix/store/foobar\) is a string-like value, but it should be a path instead.
    \s*Paths in strings are not supported by `lib.fileset`, use `lib.sources` or derivations instead.

    but this was the actual error:

    error: lib.fileset.toSource: `root` (/nix/store/foobar) is a string-like value, but it should be a path instead.
        Paths in strings are not supported by `lib.fileset`, use `lib.sources` or derivations instead.

After dissecting this, I find out that apparently `\s` works on Linux, but not on Darwin for some reason!

From the bash source code, it looks like `<regex.h>` with `REG_EXTENDED` is used for all platforms the same, so there's nothing odd there. It's almost impossible to know where `<regex.h>` comes from, but it looks to be a POSIX thing.

So after digging through the almost impossible to find [POSIX specifications](https://pubs.opengroup.org/onlinepubs/007908799/xbd/re.html#tag_007_003_005), I can indeed confirm that there's no mention of `\s` or the like!

_However_, there is a mention of `[[:blank:]]`, which indeed does work on Darwin too! So we'll use that instead.

## Things done

- [x] Tested that this now works on both Linux and Darwin

---

This work is sponsored by [Antithesis](https://antithesis.com/) :sparkles:

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/291933
base-commit: 98684f4504e98c11b69cae8b9e1a7031e4989a3d
