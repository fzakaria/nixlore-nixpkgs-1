From: "quinn-dougherty" <quinn-dougherty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coqPackages.vcfloat: fix
Date: Fri, 03 Nov 2023 15:50:22 +0000
Message-ID: <264881.rc1381909637@nixpkgs.nixlore.dev>
In-Reply-To: <264881.rc1381721680@nixpkgs.nixlore.dev>
References: <264881@nixpkgs.nixlore.dev> <264881.rc1381721680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264881#discussion_r1381909637
X-GitHub-Login: quinn-dougherty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/coq-modules/vcfloat/default.nix b/pkgs/development/coq-modules/vcfloat/default.nix
> @@ -17,4 +17,9 @@ with lib; mkCoqDerivation {
> [...]
>    };
> -}
> +}).overrideAttrs (oldAttrs: {
> +  buildPhase = ''
> +    export INSTALLDIR=$out/lib/coq/${coq.coq-version}/user-contrib/vcfloat
> +    cd vcfloat
> +  '';
> +})

I tried inserting `oldAttrs.buildPhase` after my additions, and I `oldAttrs` did not have that attribute. 

What I wrote needs to happen before any calls to `make`. 

I'll check if flags can replace the `export` call, and it'd be nice if there was something like a `workdir` call.
