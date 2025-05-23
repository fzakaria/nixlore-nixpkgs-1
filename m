From: "TeofilC" <TeofilC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell-modules/generic-builder.nix: Allow running Haskell tests as passthru.tests
Date: Fri, 23 May 2025 11:35:14 +0000
Message-ID: <305958.rc2104403749@nixpkgs.nixlore.dev>
In-Reply-To: <305958.rc2020244054@nixpkgs.nixlore.dev>
References: <305958@nixpkgs.nixlore.dev> <305958.rc2020244054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305958#discussion_r2104403749
X-GitHub-Login: TeofilC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
> @@ -691,6 +706,22 @@ stdenv.mkDerivation ({
> [...]
> +          inherit (drv) meta LANG buildInputs;
> +          phases = ["unpackPhase" "patchPhase" "buildPhase"];
> +          buildPhase = ''
> +            mkdir $out
> +            runHook preCheck
> +            ${drv.test}/bin/${testExe} $checkFlags ${lib.concatStringsSep " " testFlags} 2> >(tee $out/test-stderr) | tee $out/test-stdout
> +            runHook postCheck
> +          '';

I've applied this suggestion
