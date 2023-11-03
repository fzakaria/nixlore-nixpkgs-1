From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coqPackages.vcfloat: fix
Date: Fri, 03 Nov 2023 13:57:22 +0000
Message-ID: <264881.rc1381721680@nixpkgs.nixlore.dev>
In-Reply-To: <264881.patch.dac10e92f4c6@nixpkgs.nixlore.dev>
References: <264881@nixpkgs.nixlore.dev> <264881.patch.dac10e92f4c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264881#discussion_r1381721680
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

Actually, if your goal really is to override the build phase entirely in all cases, then you could define this attribute as part of the main `mkCoqDerivation` argument, I think. Anyway, I have some doubts that the build phase should really be limited to these two commands. Do you need `INSTALLDIR` to be set during the build phase or the install phase? Because, there exists the `extraInstallFlags` attribute that you could use for that in case it's in the install phase.
