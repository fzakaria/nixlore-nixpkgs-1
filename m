From: "quinn-dougherty" <quinn-dougherty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coqPackages.vcfloat: fix
Date: Fri, 03 Nov 2023 16:10:39 +0000
Message-ID: <264881.rc1381932651@nixpkgs.nixlore.dev>
In-Reply-To: <264881.rc1381721680@nixpkgs.nixlore.dev>
References: <264881@nixpkgs.nixlore.dev> <264881.rc1381721680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264881#discussion_r1381932651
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

update: `COQMF_COQLIB` (the only variable `installFlags` touches) really seems for the target dir, not the source dir. Nevertheless, I tried `-f vcfloat/Makefile` (since the whole question is that `Makefile` is in a subdirectory rather than root) and the build goes through but nothing I need is in `result` dir. 

I tried the first way I did it but commenting out `export INSTALLDIR=...`, and the build failed with an error message telling me to put it back.
