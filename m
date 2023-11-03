From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coqPackages.vcfloat: fix
Date: Fri, 03 Nov 2023 17:38:29 +0000
Message-ID: <264881.rc1382021594@nixpkgs.nixlore.dev>
In-Reply-To: <264881.rc1381721680@nixpkgs.nixlore.dev>
References: <264881@nixpkgs.nixlore.dev> <264881.rc1381721680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264881#discussion_r1382021594
X-GitHub-Login: Zimmi48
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

If what you are attempting is to run something before the call to `make`, then using `preBuild` should work.
