From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] postgresql: split -lib and -dev outputs cleanly
Date: Sat, 20 Apr 2024 16:21:58 +0000
Message-ID: <294504.c2067720971@nixpkgs.nixlore.dev>
In-Reply-To: <294504@nixpkgs.nixlore.dev>
References: <294504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294504#issuecomment-2067720971
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After the merge of #293996, this is now rebased. I made the following changes:
- squashed the first 5, previously cherry-picked, commits in a single commit to prepare `postgresql` consumers for the move the a split dev output. I found some more cases, too.
- changed the `libpq` package to be a thin symlinked wrapper around the `postgresql.lib` and `postgresql.dev` outputs as suggested in https://github.com/NixOS/nixpkgs/pull/294504#issuecomment-2002080447.
- added another commit to make use of this new `libpq` package in a few places. To avoid unnecessary additional maintainer pings, I tried the same packages that were already modified in the first commit. Of course, using `libpq` instead of `postgresql` across nixpkgs would be a much bigger effort later on.

This means that I now built some of the consumers of `postgresql` / `libpq` with the new outputs - works fine, so far! I will keep building more versions, extensions and consumers... but nothing has failed, so far.
