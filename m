From: "DanielSidhion" <DanielSidhion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] doc: improve fetchers overview, deduplicate readme content, follow doc conventions
Date: Sun, 31 Mar 2024 06:17:00 +0000
Message-ID: <297654.rc1545557122@nixpkgs.nixlore.dev>
In-Reply-To: <297654.patch.defeadfac852@nixpkgs.nixlore.dev>
References: <297654@nixpkgs.nixlore.dev> <297654.patch.defeadfac852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297654#discussion_r1545557122
X-GitHub-Login: DanielSidhion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/build-helpers/fetchers.chapter.md b/doc/build-helpers/fetchers.chapter.md
> @@ -17,28 +13,90 @@ The differences are explained in this list:
> [...]
> +   Nixpkgs does not standardise on any one format.
> +
> +   You can convert between hash formats with [`nix-hash`](https://nixos.org/manual/nix/stable/command-ref/nix-hash).
> +
> +4. Extract the hash from a local source archive with `sha256sum`.
> +   Use `nix-prefetch-url file:///path/to/archive` if you want the custom Nix `base32` hash.
> +
> +5. Trust on first use: set the hash to one of

Every other method is also trust-on-first-use depending on how you see it. This is the only method that someone can follow without having to learn beforehand how exactly a fetcher calculates the hash (e.g. `fetchzip` uses recursive hash, so blindly using `nix-prefetch-url` or `sha256sum` won't give the correct hash).

```suggestion
5. []{#sec-pkgs-fetchers-updating-source-hashes-fakehash-method} In your package recipe, set the hash to one of
```
