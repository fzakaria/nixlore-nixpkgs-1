From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] osu-lazer{,-bin}: 2024.1115.3 -> 2024.1208.0
Date: Mon, 09 Dec 2024 09:00:58 +0000
Message-ID: <363501.rc1875606957@nixpkgs.nixlore.dev>
In-Reply-To: <363501.patch.4059d2a94c15@nixpkgs.nixlore.dev>
References: <363501@nixpkgs.nixlore.dev> <363501.patch.4059d2a94c15@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363501#discussion_r1875606957
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/os/osu-lazer-bin/package.nix b/pkgs/by-name/os/osu-lazer-bin/package.nix
> @@ -95,7 +95,7 @@ else
>            --set OSU_EXTERNAL_UPDATE_PROVIDER 1
>          install -m 444 -D ${contents}/osu!.desktop -t $out/share/applications
>          for i in 16 32 48 64 96 128 256 512 1024; do
> -          install -D ${contents}/osu!.png $out/share/icons/hicolor/''${i}x$i/apps/osu!.png
> +          install -D ${contents}/osu.png $out/share/icons/hicolor/''${i}x$i/apps/osu.png

(partial) diff between the previous and this AppImage:
```diff
diff -r old/osu!.desktop new/osu!.desktop
2d1
< 
8,9c7,8
< Icon=osu!
< Exec=osu!
---
> Icon=osu
> Exec=osu! %u
15c14
```
I assume we should do the same for the `osu-lazer` too (edit: yes, in `share/icons/hicolor/**/apps` there is an `osu.png`)
