From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] evcxr: remove mold on darwin by default
Date: Thu, 15 May 2025 12:22:15 +0000
Message-ID: <407087.rc2091049332@nixpkgs.nixlore.dev>
In-Reply-To: <407087.rc2089490714@nixpkgs.nixlore.dev>
References: <407087@nixpkgs.nixlore.dev> <407087.rc2089490714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407087#discussion_r2091049332
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ev/evcxr/package.nix b/pkgs/by-name/ev/evcxr/package.nix
> @@ -67,12 +69,14 @@ rustPlatform.buildRustPackage (finalAttrs: {
> [...]
> +            lib.makeBinPath (
> +              [
> +                cargo
> +                gcc
> +              ]
> +              ++ lib.optional withMold mold
> +              ++ [ rustc ]
> +            )

> Yes, but what if you just don't want to use mold at all? Especially since it's the default and such, you'd then need to do :linker ldd or :linker system every time... I figured that it can't hurt to make it overridable, no?

Alright, fair enough.
