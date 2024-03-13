From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] atlauncher: refactor
Date: Wed, 13 Mar 2024 15:23:13 +0000
Message-ID: <286380.rc1523471110@nixpkgs.nixlore.dev>
In-Reply-To: <286380.patch.248f6447fdd8@nixpkgs.nixlore.dev>
References: <286380@nixpkgs.nixlore.dev> <286380.patch.248f6447fdd8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286380#discussion_r1523471110
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/at/atlauncher/package.nix b/pkgs/by-name/at/atlauncher/package.nix
> @@ -1,52 +1,66 @@
> [...]
>    installPhase = ''
>      runHook preInstall
>  
> -    mkdir -p $out/bin $out/share/java
> -    cp $src $out/share/java/ATLauncher.jar
> +    install -D -m 444 $src $out/share/java/ATLauncher.jar
>  
>      makeWrapper ${jre}/bin/java $out/bin/atlauncher \

Since it's available on Darwin, shouldn't it be better to use `makeBinaryWrapper`?
