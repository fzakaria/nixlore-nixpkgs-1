From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib: add flake information to lib.trivial
Date: Fri, 19 Jan 2024 21:09:21 +0000
Message-ID: <278522.rc1459776358@nixpkgs.nixlore.dev>
In-Reply-To: <278522.patch.ab358509ce4d@nixpkgs.nixlore.dev>
References: <278522@nixpkgs.nixlore.dev> <278522.patch.ab358509ce4d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278522#discussion_r1459776358
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/trivial.nix b/lib/trivial.nix
> @@ -232,6 +232,45 @@ in {
> [...]
> +    else
> +      # Here ../. is not in the store already, so we need to use string interpolation to copy the path to the store.
> +      "${../.}";
> +
> +  /* Whether this nixpkgs is being used directly as a flake.
> +
> +     Note that this is not set for `import nixpkgs` from another flake; it is
> +     only set if using nixpkgs.legacyPackages.lib or the `lib` flake.

```suggestion
     only set if using nixpkgs.legacyPackages.lib or the `lib` flake.
     
     Type: Bool
```
