From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] osu-lazer{,-bin}: 2024.817.0 -> 2024.906.1
Date: Sat, 07 Sep 2024 17:07:20 +0000
Message-ID: <340125.rc1748705753@nixpkgs.nixlore.dev>
In-Reply-To: <340125.patch.51dc189cf999@nixpkgs.nixlore.dev>
References: <340125@nixpkgs.nixlore.dev> <340125.patch.51dc189cf999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340125#discussion_r1748705753
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/osu-lazer/bin.nix b/pkgs/games/osu-lazer/bin.nix
> @@ -64,10 +65,13 @@ else appimageTools.wrapType2 {
> [...]
>      in
>      ''
> -      mv -v $out/bin/${pname} $out/bin/osu\!
> -      install -m 444 -D ${contents}/osu\!.desktop -t $out/share/applications
> +      . ${makeWrapper}/nix-support/setup-hook
> +      mv -v $out/bin/${pname} $out/bin/osu!
> +      wrapProgram $out/bin/osu! \
> +        --set OSU_EXTERNAL_UPDATE_PROVIDER 1

Seems to be working:
![2024-09-07-180646_hyprshot](https://github.com/user-attachments/assets/eab824f4-3ce8-47b2-b4c4-73dfd16f3c5e)
