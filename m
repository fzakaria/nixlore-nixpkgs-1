From: "asymmetric" <asymmetric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] taler-exchange: add missing script dependencies
Date: Fri, 29 Nov 2024 11:05:44 +0000
Message-ID: <359602.rc1863356360@nixpkgs.nixlore.dev>
In-Reply-To: <359602.patch.2cc0985f29da@nixpkgs.nixlore.dev>
References: <359602@nixpkgs.nixlore.dev> <359602.patch.2cc0985f29da@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359602#discussion_r1863356360
X-GitHub-Login: asymmetric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/taler-exchange/package.nix b/pkgs/by-name/ta/taler-exchange/package.nix
> @@ -90,6 +92,13 @@ stdenv.mkDerivation (finalAttrs: {
>      popd
>    '';
>  
> +  postFixup = ''
> +    for file in taler-config taler-exchange-kyc-{kycaid,persona}-converter.sh taler-unified-setup.sh; do
> +      wrapProgram $out/bin/$file \
> +        --prefix PATH : ${lib.makeBinPath [ gnunet ]}

A bunch of scripts need jq, so that should be added as well.
