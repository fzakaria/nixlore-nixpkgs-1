From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rPackages.ChemmineOB: fix compile error
Date: Wed, 30 Oct 2024 10:16:33 +0000
Message-ID: <351013.rc1822295639@nixpkgs.nixlore.dev>
In-Reply-To: <351013.patch.069077c37975@nixpkgs.nixlore.dev>
References: <351013@nixpkgs.nixlore.dev> <351013.patch.069077c37975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351013#discussion_r1822295639
X-GitHub-Login: jbedo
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

Can this commit be backported rather than the substitution below?
