From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hentai-at-home: 1.6.3 -> 1.6.4
Date: Fri, 10 Jan 2025 07:47:05 +0000
Message-ID: <364988.rc1909951417@nixpkgs.nixlore.dev>
In-Reply-To: <364988.rc1905678156@nixpkgs.nixlore.dev>
References: <364988@nixpkgs.nixlore.dev> <364988.rc1905678156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364988#discussion_r1909951417
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/he/hentai-at-home/package.nix b/pkgs/by-name/he/hentai-at-home/package.nix
> @@ -28,24 +27,31 @@ stdenvNoCC.mkDerivation (finalAttrs: {
> [...]
> +    runHook preInstall
> +
>      mkdir -p $out/share/java
>      cp build/HentaiAtHome.jar $out/share/java
>  
>      mkdir -p $out/bin
> -    makeWrapper ${jre_headless}/bin/java $out/bin/HentaiAtHome \
> +    makeWrapper ${jdk_headless}/bin/java $out/bin/HentaiAtHome \

This is not a practice related to this special case. It is generally more robust to use `getExe` rather than hardcoding the path with `/bin`.
I agree that in this case, it will most likely never be important, so if you wish to keep it this way, that would be fine by me too.
