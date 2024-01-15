From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib: add flake information to lib.trivial
Date: Mon, 15 Jan 2024 20:08:07 +0000
Message-ID: <278522.rc1452713520@nixpkgs.nixlore.dev>
In-Reply-To: <278522.patch.ab358509ce4d@nixpkgs.nixlore.dev>
References: <278522@nixpkgs.nixlore.dev> <278522.patch.ab358509ce4d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278522#discussion_r1452713520
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/trivial.nix b/lib/trivial.nix
> @@ -232,6 +232,31 @@ in {
> [...]
> +    # the string with context. Not much we can do.
> +    then "${../.}"
> +    else builtins.storePath ../.;
> +
> +  /* Whether this nixpkgs is being used natively as a flake.
> +
> +     Note that this is not set for `import nixpkgs` inside a flake,
> +     only for native flake usage.

What's "native flake usage"? I guess this really just means using `legacyPackages` or the `lib` flake directly. I think this should be worded more clearly here.
