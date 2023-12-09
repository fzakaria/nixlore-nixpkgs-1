From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: Add contribution guidelines
Date: Sat, 09 Dec 2023 13:23:05 +0000
Message-ID: <272083.rc1421420396@nixpkgs.nixlore.dev>
In-Reply-To: <272083.rc1419944676@nixpkgs.nixlore.dev>
References: <272083@nixpkgs.nixlore.dev> <272083.rc1419944676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272083#discussion_r1421420396
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/README.md b/lib/README.md
> @@ -36,6 +36,69 @@ The [module system](https://nixos.org/manual/nixpkgs/#module-system) spans multi
> [...]
> +
> +### Make one PR for each change
> +
> +Don't have multiple changes in one PR, instead split it up into multiple ones.
> +
> +This keeps the conversation focused and has a higher chance of getting merged.
> +
> +### Name the interface appropriately

If we're going to refer to languages, we'd have to point out the differences as well. That is, link to a document that does that.
Here's a few things:
- Nix lists don't have lazy spines like in Haskell, nor is cons cheap.
- Maybe and Nullable are very different. `mapNullable` is not a lawful functor. It behaves like `>>=` / `flatMap`. `Nullable (Nullable a) == Nullable a`, etc. Less suitable for composition.
- Haskell `Map.union` is flipped compared to `//`.
