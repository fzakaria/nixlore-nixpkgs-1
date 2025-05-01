From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] banana-accounting: 10.0.12 -> 10.1.24
Date: Thu, 01 May 2025 19:10:08 +0000
Message-ID: <399035.rc2070679074@nixpkgs.nixlore.dev>
In-Reply-To: <399035.patch.22809c01e492@nixpkgs.nixlore.dev>
References: <399035@nixpkgs.nixlore.dev> <399035.patch.22809c01e492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399035#discussion_r2070679074
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/banana-accounting/package.nix b/pkgs/by-name/ba/banana-accounting/package.nix
> @@ -38,25 +40,24 @@ stdenv.mkDerivation {
> [...]
>  
>    installPhase = ''
>      runHook preInstall
> -    mkdir -p $out/bin
> -    mv ./* $out
> -    ln -s $out/usr/bin/bananaplus $out/bin/
> +
> +    cp -r usr $out

This change seems to spam $out/share with paths that may collide in a fhs env, there is also the qt conf file in $out/bin that ideally would not be there, is it possible to for example put everything into $out/opt and link it where it should be?
