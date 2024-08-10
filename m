From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bash-language-server: fix broken package
Date: Sat, 10 Aug 2024 15:18:28 +0000
Message-ID: <333701.rc1712661697@nixpkgs.nixlore.dev>
In-Reply-To: <333701.rc1712661252@nixpkgs.nixlore.dev>
References: <333701@nixpkgs.nixlore.dev> <333701.rc1712661252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333701#discussion_r1712661697
X-GitHub-Login: amarshall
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

I think it’s reasonable that if the user has shellcheck in their $PATH, that one should take precedence.
