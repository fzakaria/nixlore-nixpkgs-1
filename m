From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pakcs: 3.6.0 -> 3.7.2, build on ghc9
Date: Sat, 05 Oct 2024 09:10:15 +0000
Message-ID: <346268.rc1788544994@nixpkgs.nixlore.dev>
In-Reply-To: <346268.patch.d949ebd0d096@nixpkgs.nixlore.dev>
References: <346268@nixpkgs.nixlore.dev> <346268.patch.d949ebd0d096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346268#discussion_r1788544994
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/pakcs/default.nix b/pkgs/development/compilers/pakcs/default.nix
> @@ -1,25 +1,39 @@
> [...]
> -      }) (super.callPackage ./curry-frontend.nix { });
> +      curry-frontend = lib.pipe (super.callPackage ./curry-frontend.nix { })
> +        [ haskell.lib.doJailbreak
> +          (haskell.lib.compose.overrideCabal (drv: {
> +            inherit src;
> +            postUnpack = "sourceRoot+=/frontend";
> +
> +            # NOTE: We cannot use `appendPatches` because it conflicts with `overrideCabal`

`appendPatches` should do the same as you have written out here. Any specific problems?
