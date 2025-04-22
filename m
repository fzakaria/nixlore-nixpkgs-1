From: "rafaelrc7" <rafaelrc7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] starsector: refactor, initial modding infrastructure
Date: Tue, 22 Apr 2025 22:55:18 +0000
Message-ID: <352214.rc2054996594@nixpkgs.nixlore.dev>
In-Reply-To: <352214.patch.4402c5812b00@nixpkgs.nixlore.dev>
References: <352214@nixpkgs.nixlore.dev> <352214.patch.4402c5812b00@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352214#discussion_r2054996594
X-GitHub-Login: rafaelrc7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/starsector/mods.nix b/pkgs/by-name/st/starsector/mods.nix
> @@ -0,0 +1,125 @@
> [...]
> +        };
> +      }
> +      // args
> +    );
> +in
> +{
> +  inherit mkStarsectorMod;
> +}

```suggestion
mkStarsectorMod
```
You are creating a attr set `{ mkStarsectorMod = <fun>; }` that then is imported in [package.nix:35](https://github.com/NixOS/nixpkgs/pull/352214/files#diff-eaaf8b4f052c59daa55691dc2970731efb8f55944142d14e712b279e49a9d79cR35) it becomes `mkStarsectorMod = { mkStarsectorMod = <fun>; }`. So when calling the function when trying to build the package you must write `starsector.mkStarsectorMod.mkStarsectorMod`.
