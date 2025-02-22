From: "cherrypiejam" <cherrypiejam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] typst: add initial support for typst packages
Date: Sat, 22 Feb 2025 23:29:47 +0000
Message-ID: <369283.c2676448045@nixpkgs.nixlore.dev>
In-Reply-To: <369283@nixpkgs.nixlore.dev>
References: <369283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369283#issuecomment-2676448045
X-GitHub-Login: cherrypiejam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Some questions:
> 
>  * Does the script always re-generate `typst-packages-from-universe.toml` from scratch? How much time would it take for each generation? The pre-fetching could be quite expensive, and we could consider reusing part of the previous hashes in future PRs.

Yes. I am running it on a AMD Ryzen 7 7840U machine with 16 hardware threads + 32 GB DDR5 SDRAM, which takes approx. 3 mins. This includes the downloading time of Typst universe git repo (for traversing dependencies).

>  * The script seems run in parallel, which is beneficial performance-wise. What is the approximate RAM consumption?

Peak memory is 1.3 GB.
