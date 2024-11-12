From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Add yarn-berry3 and yarn-berry4 to fetch and use version 2 yarn.lock files
Date: Tue, 12 Nov 2024 09:18:53 +0000
Message-ID: <355053.rc1837745416@nixpkgs.nixlore.dev>
In-Reply-To: <355053.rc1836951532@nixpkgs.nixlore.dev>
References: <355053@nixpkgs.nixlore.dev> <355053.rc1836951532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355053#discussion_r1837745416
X-GitHub-Login: doronbehar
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

> currently, the CI does not complain. Should we wait for an update there?

It won't complain either way, I'm just an advocate of minimal diffs, and an advocate of always putting `*Inputs` and other attributes, that very often grow/change in future updates of a package in multiple lines.
