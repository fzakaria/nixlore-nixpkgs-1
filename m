From: "xinyangli" <xinyangli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eudic: fix desktop item
Date: Sun, 15 Dec 2024 14:36:14 +0000
Message-ID: <364811.rc1885725438@nixpkgs.nixlore.dev>
In-Reply-To: <364811.rc1885709809@nixpkgs.nixlore.dev>
References: <364811@nixpkgs.nixlore.dev> <364811.rc1885709809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364811#discussion_r1885725438
X-GitHub-Login: xinyangli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/eu/eudic/package.nix b/pkgs/by-name/eu/eudic/package.nix
> @@ -71,11 +70,16 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +    makeWrapper $out/share/eusoft-eudic/eudic $out/bin/eudic \
> +      --inherit-argv0
>  
>      runHook postInstall
>    '';
>  
> +  postFixup = ''
> +    sed -i "s:/usr/share/eusoft-eudic/AppRun:$out/bin/eudic:" $out/share/applications/eusoft-eudic.desktop

Fixed and tested. Thanks for letting me know!
