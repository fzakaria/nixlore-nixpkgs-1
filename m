From: "DanielSidhion" <DanielSidhion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] doc: improve fetchers overview, deduplicate readme content, follow doc conventions
Date: Sun, 31 Mar 2024 06:06:03 +0000
Message-ID: <297654.rc1545555784@nixpkgs.nixlore.dev>
In-Reply-To: <297654.patch.defeadfac852@nixpkgs.nixlore.dev>
References: <297654@nixpkgs.nixlore.dev> <297654.patch.defeadfac852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297654#discussion_r1545555784
X-GitHub-Login: DanielSidhion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/build-helpers/fetchers.chapter.md b/doc/build-helpers/fetchers.chapter.md
> @@ -17,28 +13,90 @@ The differences are explained in this list:
> [...]
> +
> +A similar problem arises while testing changes to a fetcher's implementation.
> +If the output of the derivation already exists in the Nix store, test failures can go undetected.
> +The [`invalidateFetcherByDrvHash`](#tester-invalidateFetcherByDrvHash) function helps prevent reusing cached derivations.
> +
> +## Updating source hashes {#sec-pkgs-fetchers-updating-source-hashes}
> +
> +There are several ways to obtain a remote source's hash.

```suggestion
There are several ways to obtain the hash corresponding to a remote source.
Unless you understand how the fetcher you're using calculates the hash from the downloaded contents, you should use [the fake hash method](#sec-pkgs-fetchers-updating-source-hashes-fakehash-method).
```
