From: "lolbinarycat" <lolbinarycat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] doc: improve fetchers overview, deduplicate readme content, follow doc conventions
Date: Sun, 31 Mar 2024 19:59:58 +0000
Message-ID: <297654.rc1545793943@nixpkgs.nixlore.dev>
In-Reply-To: <297654.patch.defeadfac852@nixpkgs.nixlore.dev>
References: <297654@nixpkgs.nixlore.dev> <297654.patch.defeadfac852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297654#discussion_r1545793943
X-GitHub-Login: lolbinarycat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/build-helpers/fetchers.chapter.md b/doc/build-helpers/fetchers.chapter.md
> @@ -1,66 +1,159 @@
> [...]
> +   Use `nix-prefetch-url file:///path/to/archive` if you want the custom Nix `base32` hash.
> +
> +5. []{#sec-pkgs-fetchers-updating-source-hashes-fakehash-method} In your package recipe, set the hash to one of
> +
> +   - `""`
> +   - `lib.fakeHash`
> +   - `lib.fakeSha256`
> +   - `lib.fakeSha512`

this is the simplest and most generic solution, it works the same for any fetcher or fixed-output derivation, i would reccomend moving this to number 1 and shifting the others down.
