From: "Kupac" <Kupac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rPackages.ChemmineOB: fix compile error
Date: Wed, 30 Oct 2024 21:59:47 +0000
Message-ID: <351013.rc1823469265@nixpkgs.nixlore.dev>
In-Reply-To: <351013.rc1822295639@nixpkgs.nixlore.dev>
References: <351013@nixpkgs.nixlore.dev> <351013.rc1822295639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351013#discussion_r1823469265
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

You mean instead of patching (replacing) the ChemmineOB code, I should try to reverse the changes in  the openbabel code? I'm not sure how long that would work. Also, I know how to forward patch (add it to the patches attribute), but don't know how to do it the other way around. If you tell me, I can try.
