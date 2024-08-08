From: "s0me1newithhand7s" <s0me1newithhand7s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mindustry: added zenity to dependencies
Date: Thu, 08 Aug 2024 18:57:44 +0000
Message-ID: <332917.rc1710111349@nixpkgs.nixlore.dev>
In-Reply-To: <332917.rc1710110037@nixpkgs.nixlore.dev>
References: <332917@nixpkgs.nixlore.dev> <332917.rc1710110037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332917#discussion_r1710111349
X-GitHub-Login: s0me1newithhand7s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/mindustry/default.nix b/pkgs/games/mindustry/default.nix
> @@ -188,6 +189,7 @@ stdenv.mkDerivation {
>        install -Dm644 desktop/build/libs/Mindustry.jar $out/share/mindustry.jar
>        mkdir -p $out/bin
>        makeWrapper ${jdk}/bin/java $out/bin/mindustry \
> +        ${lib.optionalString stdenv.isLinux "--suffix PATH ${lib.makeBinPath [zenity]}"} \

'k!
