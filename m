From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mindustry: added zenity to dependencies
Date: Thu, 08 Aug 2024 06:58:09 +0000
Message-ID: <332917.rc1708779221@nixpkgs.nixlore.dev>
In-Reply-To: <332917.rc1708651788@nixpkgs.nixlore.dev>
References: <332917@nixpkgs.nixlore.dev> <332917.rc1708651788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332917#discussion_r1708779221
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/mindustry/default.nix b/pkgs/games/mindustry/default.nix
> @@ -188,6 +189,7 @@ stdenv.mkDerivation {
>        install -Dm644 desktop/build/libs/Mindustry.jar $out/share/mindustry.jar
>        mkdir -p $out/bin
>        makeWrapper ${jdk}/bin/java $out/bin/mindustry \
> +        ${lib.optionalString stdenv.isLinux "--set PATH ${lib.makeBinPath [zenity]}"} \

I suggested `--set` because `zenity` is the only program mindustry is supposed to execute. It shouldn't need anything else from the environment. `--prefix` should be equivalent to `--set` in this case, so if we want the user to be able to provide a different `zenity` at runtime we should rather use `--suffix`.
