From: "limwa" <limwa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] deno: 2.3.5 -> 2.3.6, fix tests
Date: Wed, 18 Jun 2025 18:27:07 +0000
Message-ID: <416177.rc2155239042@nixpkgs.nixlore.dev>
In-Reply-To: <416177.rc2155237184@nixpkgs.nixlore.dev>
References: <416177@nixpkgs.nixlore.dev> <416177.rc2155237184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416177#discussion_r2155239042
X-GitHub-Login: limwa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/deno/package.nix b/pkgs/by-name/de/deno/package.nix
> @@ -21,25 +22,33 @@
> [...]
> -  cargoHash = "sha256-XJy7+cARYEX8tAPXLHJnEwXyZIwPaqhM7ZUzoem1Wo0=";
> +  cargoHash = "sha256-UTnT+spuP9EJmvDDzDLJ4pxbIJhryzwBEU9SQi1UbVM=";
> +  cargoPatches = [
> +    (fetchpatch {
> +      name = "fix-sigsegv-on-x86_64-unknown-linux-gnu-targets";
> +      url = "https://github.com/denoland/deno/commit/9dd0e9aa15dfab867c16155aa719a2ed38b23308.patch";
> +      hash = "sha256-gf0seGjeS7yyXIRZq/XMKqhtvXkv1+TufCBcCudv+gA=";
> +    })

Ah, this can be applied in `patches` instead of `cargoPatches` now, by the way, because there are no changes to `Cargo.lock`.
