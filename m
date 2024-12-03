From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] ci: eval for pkgsStatic
Date: Tue, 03 Dec 2024 19:12:58 +0000
Message-ID: <361529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361529
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now that eval is running nicely in Github Actions, I wonder whether it would be possible to add more systems - just to make sure eval is not [easily broken](https://github.com/NixOS/nixpkgs/pull/361265)?

Since [RFC46](https://github.com/NixOS/rfcs/blob/master/rfcs/0046-platform-support-tiers.md) is not really much help to figure out which platforms to do this on, I went grepping:

```
grep -ohrIE '(Platform|cc|stdenv|bintools)\.(is|use)[^ .]+\b' . | sed -e 's/^.*\.//g' | sort | uniq | xargs -I {} sh -c 'echo -n "{} "; grep -Ir "\b{}\b" . | wc -l'
```

The idea is: The more conditionals a platform uses in nixpkgs, the more useful an eval CI check is. I ran the numbers and cut off everything below 50 hits.

conditional | n |  eval
-- | -- | --
isDarwin | 6366 | :heavy_check_mark: :heavy_check_mark: 
isLinux | 2420 | :heavy_check_mark: :heavy_check_mark: 
isAarch64 | 689 | :heavy_check_mark: :heavy_check_mark: 
isClang | 458 | :heavy_check_mark: :heavy_check_mark: 
isStatic | 436 |  
isx86_64 | 364 | :heavy_check_mark: :heavy_check_mark: 
isMusl | 252 |  
isGNU | 186 | :heavy_check_mark: :heavy_check_mark: 
isWindows | 176 |  
isx86 | 134 | :heavy_check_mark: :heavy_check_mark: 
isFreeBSD | 128 |  
useLLVM | 118 |  
is64bit | 103 | :heavy_check_mark: :heavy_check_mark: :heavy_check_mark: :heavy_check_mark: 
isAarch32 | 93 |  
isi686 | 92 |  
isMinGW | 86 |  
isCygwin | 71 |  
is32bit | 64 |  
isAarch | 55 | :heavy_check_mark: :heavy_check_mark: 
isGhcjs | 50 |  

My conclusion: pkgsStatic on x86_64-linux, which covers both `isStatic` and `isMusl` is the next logical target. Especially, because eval currently succeeds as well.

I also tried x86_64-freebsd, which would give us `isFreeBSD` and `useLLVM` and x86_64-cygwin, which would give us `isWindows` and `isCygwin`. Both failed eval right now.

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/361529
base-commit: 7cc48215b1c37d509092357a763149c252e249c3
