From: "chewblacka" <chewblacka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] get_iplayer: 3.33 -> 3.34
Date: Sun, 05 Nov 2023 21:43:51 +0000
Message-ID: <265660.rc1382655071@nixpkgs.nixlore.dev>
In-Reply-To: <265660.rc1382585014@nixpkgs.nixlore.dev>
References: <265660@nixpkgs.nixlore.dev> <265660.rc1382585014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265660#discussion_r1382655071
X-GitHub-Login: chewblacka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/get_iplayer/default.nix b/pkgs/applications/misc/get_iplayer/default.nix
> @@ -33,10 +33,9 @@ perlPackages.buildPerlPackage rec {
> [...]
>      runHook preInstall
>  
> -    mkdir -p $out/bin $out/share/man/man1
> -    cp get_iplayer $out/bin
> +    install -D get_iplayer -t $out/bin
>      wrapProgram $out/bin/get_iplayer --suffix PATH : ${lib.makeBinPath [ atomicparsley ffmpeg ]} --prefix PERL5LIB : $PERL5LIB
> -    cp get_iplayer.1 $out/share/man/man1
> +    install -D get_iplayer.1 -t $out/share/man/man1

Didn't know about that option. I think I'll stick with plain `install` though to avoid having to add in another dependency. Many thanks!
