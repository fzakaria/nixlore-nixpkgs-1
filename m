From: "s0me1newithhand7s" <s0me1newithhand7s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mindustry: added zenity to dependencies
Date: Thu, 08 Aug 2024 05:54:07 +0000
Message-ID: <332917.rc1708684086@nixpkgs.nixlore.dev>
In-Reply-To: <332917.rc1708651788@nixpkgs.nixlore.dev>
References: <332917@nixpkgs.nixlore.dev> <332917.rc1708651788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332917#discussion_r1708684086
X-GitHub-Login: s0me1newithhand7s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/mindustry/default.nix b/pkgs/games/mindustry/default.nix
> @@ -188,6 +189,7 @@ stdenv.mkDerivation {
>        install -Dm644 desktop/build/libs/Mindustry.jar $out/share/mindustry.jar
>        mkdir -p $out/bin
>        makeWrapper ${jdk}/bin/java $out/bin/mindustry \
> +        ${lib.optionalString stdenv.isLinux "--set PATH ${lib.makeBinPath [zenity]}"} \

> Ah. I think `--prefix`-ing the PATH is generally preferrable, as it is more composable with the environment.

seems legit and i won't disagree, asap i'll commit and force-push, in case one of maintainers agree with it. :D
