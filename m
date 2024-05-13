From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] duckstation: 0.1-6292 -> 0.1-6658
Date: Mon, 13 May 2024 00:41:13 +0000
Message-ID: <309064.rc1597758515@nixpkgs.nixlore.dev>
In-Reply-To: <309064.rc1595249685@nixpkgs.nixlore.dev>
References: <309064@nixpkgs.nixlore.dev> <309064.rc1595249685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309064#discussion_r1597758515
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -2664,7 +2664,21 @@ with pkgs;
> [...]
>    };
>  
> -  duckstation = qt6Packages.callPackage ../applications/emulators/duckstation { };
> +  duckstation = callPackage ../by-name/du/duckstation/package.nix {
> +    shaderc = shaderc.overrideAttrs (old: {
> +      patches = (old.patches or [ ]) ++ [
> +        (fetchpatch {
> +          url = "file://${duckstation.src}/scripts/shaderc-changes.patch";

> Hmm it is not clear from what you are saying, why does `shaderc` needs to get this patch.

Basically it is a vendoring, but made via patches instead of using git modules or scripts.

> 
> If without the patch `duckstation` is not usable, then I don't think it is too bad if it is not trivial to override the `shaderc` that is eventually used.

It has an extra problem: if the shaderc is patched and built inside duckstation, then duckstation requires a nested building, and an expression should build only one thing, not two.

> 
> Eitherway, when a user is attempting to override a package, usually they need to read the source code anyway, so I don't think the POLA argument applies here, because if anyway you have to read the source code you won't be "astonished".

The expression should be encapsulated, acting like a blackbox. For all effects and purposes, Nixpkgs is an API,  sorta. 
It is not transparent to declare `shaderc` as an input when it is an implementation detail of that expression.

> 
> You can still provide the user the ability to override the `shaderc` that is actually used in the package, by defining it in the `passthru`, and use it as so:

This is too confusing.

First, usually passthru is used to emit informations about the expression, not as an input.
Second, your suggestion looks like a convoluted form of doing the same: patching an input.
