From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bash-language-server: fix broken package
Date: Sat, 10 Aug 2024 17:21:11 +0000
Message-ID: <333701.rc1712677896@nixpkgs.nixlore.dev>
In-Reply-To: <333701.rc1712661252@nixpkgs.nixlore.dev>
References: <333701@nixpkgs.nixlore.dev> <333701.rc1712661252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333701#discussion_r1712677896
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/bash-language-server/package.nix b/pkgs/by-name/ba/bash-language-server/package.nix
> @@ -53,13 +53,15 @@ stdenv.mkDerivation (finalAttrs: {
>  
>      # Create the executable, based upon what happens in npmHooks.npmInstallHook
>      makeWrapper ${lib.getExe nodejs} $out/bin/bash-language-server \
> -      --prefix PATH : ${lib.makeBinPath [ shellcheck ]} \
> +      --suffix PATH : ${lib.makeBinPath [ shellcheck ]} \

> I think it’s reasonable that if the user has shellcheck in their $PATH, that one should take precedence.

That's indeed a good reason to use `--suffix`. Could you explain that in the commit message please?
