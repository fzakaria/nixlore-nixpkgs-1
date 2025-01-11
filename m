From: "TerrorJack" <TerrorJack@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hentai-at-home: 1.6.3 -> 1.6.4
Date: Sat, 11 Jan 2025 07:49:18 +0000
Message-ID: <364988.rc1911925799@nixpkgs.nixlore.dev>
In-Reply-To: <364988.rc1905678156@nixpkgs.nixlore.dev>
References: <364988@nixpkgs.nixlore.dev> <364988.rc1905678156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364988#discussion_r1911925799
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

I see. IMHO `getExe` adds cognitive overhead for derivations with more than one binary, because you need to check the `mainProgram`. And the choice of `mainProgram` is arguable (e.g. it may be more sensible to set to `javac` for `jdk` and `java` for `jre`, though I know `jre` is just alias of `jdk` these days)
