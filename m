From: "DanielSidhion" <DanielSidhion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] doc: improve fetchers overview, deduplicate readme content, follow doc conventions
Date: Sun, 31 Mar 2024 06:36:37 +0000
Message-ID: <297654.rc1545559915@nixpkgs.nixlore.dev>
In-Reply-To: <297654.patch.defeadfac852@nixpkgs.nixlore.dev>
References: <297654@nixpkgs.nixlore.dev> <297654.patch.defeadfac852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297654#discussion_r1545559915
X-GitHub-Login: DanielSidhion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/build-helpers/fetchers.chapter.md b/doc/build-helpers/fetchers.chapter.md
> @@ -70,28 +126,32 @@ fetchurl {
> [...]
> -A similar problem arises while testing changes to a fetcher's implementation.
> -If the output of the derivation already exists in the Nix store, test failures can go undetected.
> -The [`invalidateFetcherByDrvHash`](#tester-invalidateFetcherByDrvHash) function helps prevent reusing cached derivations.
> +- `http://` URLs are not secure to prefetch hashes.
> +
> +- Upstream hashes should be obtained via a secure protocol.
> +
> +- `https://` URLs are secure when using `nix-prefetch-*` or for upstream hashes.

```suggestion
- `https://` URLs give you more protections when using `nix-prefetch-*` or for upstream hashes.
```
