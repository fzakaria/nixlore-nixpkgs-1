From: "DanielSidhion" <DanielSidhion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] doc: improve fetchers overview, deduplicate readme content, follow doc conventions
Date: Wed, 03 Apr 2024 03:45:34 +0000
Message-ID: <297654.rc1548872065@nixpkgs.nixlore.dev>
In-Reply-To: <297654.rc1545793281@nixpkgs.nixlore.dev>
References: <297654@nixpkgs.nixlore.dev> <297654.rc1545793281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297654#discussion_r1548872065
X-GitHub-Login: DanielSidhion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/build-helpers/fetchers.chapter.md b/doc/build-helpers/fetchers.chapter.md
> @@ -1,66 +1,159 @@
> [...]
>  |-|-|-|-|-|
>  | `builtins.fetch*` | evaluation time | store path | `/nix/store`, `~/.cache/nix` | `tarball-ttl` expires, cache miss in `~/.cache/nix`, output store object not in local store |
>  | `pkgs.fetch*` | build time | derivation | `/nix/store`, substituters | output store object not available |
>  
> +:::{.tip}
> +`pkgs.fetchFrom*` helpers retrieve _snapshots_ of version-controlled sources, as opposed to the entire version history, which is more efficient.
> +:::
> +

I'll include `fetchgit` in the note. Regarding mirroring: I'll come back to this and update it with mirroring information as I make my way through documenting all the fetchers, because then I'll see which fetcher supports mirroring and which doesn't, whether there are any differences in support, and so on.

It's likely this tip will go away once all fetchers are better documented, because by then I'll have a better idea of how to organise all this fetcher-agnostic content as well.
