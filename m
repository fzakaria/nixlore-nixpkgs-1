From: "ruuda" <ruuda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging] flac: don't depend on pandoc for riscv64
Date: Thu, 17 Apr 2025 18:37:45 +0000
Message-ID: <399447.r2776621553@nixpkgs.nixlore.dev>
In-Reply-To: <399447@nixpkgs.nixlore.dev>
References: <399447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399447#pullrequestreview-2776621553
X-GitHub-Login: ruuda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM, but I have one suggestion.

Would it make sense to introduce a variable somewhere near the top, e.g.

```nix
# Manpages depend on Pandoc, which is not supported on RISCV64.
let buildManpages = !stdenv.buildPlatform.isRiscV64;
```

?

Scrolling through the collapsed diff it’s clear to me that we exclude `man` due to the Pandoc dependency, but in isolation this may not be obvious.

About the mass rebuilds, there was another change to the package 5 days ago in #398027. I don’t know when those rebuilds trigger, but it would be nice if it happened only once.

Reviewed-by: ruuda <ruuda@users.noreply.github.com>
