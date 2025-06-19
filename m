From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] bash-language-server: 5.4.0 -> 5.6.0, make reproducible
Date: Thu, 19 Jun 2025 11:05:53 +0000
Message-ID: <418130.rc2156736950@nixpkgs.nixlore.dev>
In-Reply-To: <418130.patch.32a1066961d1@nixpkgs.nixlore.dev>
References: <418130@nixpkgs.nixlore.dev> <418130.patch.32a1066961d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418130#discussion_r2156736950
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/bash-language-server/package.nix b/pkgs/by-name/ba/bash-language-server/package.nix
> @@ -45,19 +45,20 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>      runHook preInstall
>  
> -    pnpm --offline \
> -      --frozen-lockfile --ignore-script \
> -      --filter=bash-language-server \
> -      deploy --prod $out/lib/bash-language-server
> +    mkdir -p $out/{bin,lib/bash-language-server}
> +    cp -r {node_modules,server} $out/lib/bash-language-server/

Hmm how many packages are you aware of that have to do this instead of running `pnpm deploy` or `pnpm install`? Maybe it'd be worth documenting this in `doc/languages-frameworks/javascript.section.md`..
