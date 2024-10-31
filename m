From: "Kupac" <Kupac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rPackages.ChemmineOB: fix compile error
Date: Thu, 31 Oct 2024 22:07:26 +0000
Message-ID: <351013.rc1825231537@nixpkgs.nixlore.dev>
In-Reply-To: <351013.rc1822295639@nixpkgs.nixlore.dev>
References: <351013@nixpkgs.nixlore.dev> <351013.rc1822295639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351013#discussion_r1825231537
X-GitHub-Login: Kupac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
> @@ -1582,29 +1582,26 @@ let
> [...]
> -      });
> -    in
> -    old.ChemmineOB.overrideAttrs (attrs: {
> +    ChemmineOB = old.ChemmineOB.overrideAttrs (attrs: {
>        # pkg-config knows openbabel-3 without the .0
>        # Eigen3 is also looked for in the wrong location
> +      # pointer was changed in newer version of openbabel:
> +      #   https://github.com/openbabel/openbabel/commit/305a6fd3183540e4a8ae1d79d10bf1860e6aa373

i don't think that will work. I did use fetchurl with `revert = true;` argument. But the openbabel code base diverged too much since the patch (two years), so the patching fails. I think it's easier to do the replace in chemmineob.
