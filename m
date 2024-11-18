From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Add yarn-berry3 and yarn-berry4 to fetch and use version 2 yarn.lock files
Date: Mon, 18 Nov 2024 14:40:03 +0000
Message-ID: <355053.rc1846703416@nixpkgs.nixlore.dev>
In-Reply-To: <355053.rc1836951532@nixpkgs.nixlore.dev>
References: <355053@nixpkgs.nixlore.dev> <355053.rc1836951532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355053#discussion_r1846703416
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/yarn-berry/default.nix b/pkgs/development/tools/yarn-berry/default.nix
> @@ -43,16 +47,18 @@ stdenv.mkDerivation (finalAttrs: {
>    passthru.updateScript = ./update.sh;
>  
>    passthru.tests = {
> -    version = testers.testVersion {
> -      package = finalAttrs.finalPackage;
> -    };
> +    version = testers.testVersion { package = finalAttrs.finalPackage; };

Thanks, you're right. It seems I autoformatted with `nixd` as a language server which may have been outdated. I specifically used the command line and came to the same result as you did :+1:
