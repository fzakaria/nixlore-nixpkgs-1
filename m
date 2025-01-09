From: "TerrorJack" <TerrorJack@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hentai-at-home: 1.6.3 -> 1.6.4
Date: Thu, 09 Jan 2025 19:39:48 +0000
Message-ID: <364988.rc1909345641@nixpkgs.nixlore.dev>
In-Reply-To: <364988.rc1905678156@nixpkgs.nixlore.dev>
References: <364988@nixpkgs.nixlore.dev> <364988.rc1905678156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364988#discussion_r1909345641
X-GitHub-Login: TerrorJack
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

Is there any nixpkgs jdk discussion I can follow re the "eventually"? If it's transitioning to something other than `out/bin/java`, how would I get the path of e.g. `javac` since `lib.getExe` only gets the "default" executable iirc?
