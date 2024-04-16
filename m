From: "nvmd" <nvmd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kodi: 20.5 -> 21.0
Date: Tue, 16 Apr 2024 00:02:22 +0000
Message-ID: <303497.rc1566560014@nixpkgs.nixlore.dev>
In-Reply-To: <303497.rc1563954939@nixpkgs.nixlore.dev>
References: <303497@nixpkgs.nixlore.dev> <303497.rc1563954939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303497#discussion_r1566560014
X-GitHub-Login: nvmd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -35902,15 +35902,18 @@ with pkgs;
>    kodiPackages = recurseIntoAttrs (kodi.packages);
>  
>    kodi = callPackage ../applications/video/kodi {
> +    ffmpeg = ffmpeg_6-full;

Kodi also builds with "small", and even "headless" successfully, and compile-time configuration stays the same.
There are no build-time dependencies on "full".

Ffmpeg's derivation [discourages](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/libraries/ffmpeg/generic.nix#L30) the use of "full" variant.
Greping the features "full" (`withFullDeps`) variant enables, it seems highly unlikely an average Kodi setup is going to ever need them as a runtime dependency: those are mostly alternatives to already-enabled stuff or something obscure.

Maybe we should keep the regular ffmpeg variant here, "full" doesn't seem to provide any additional value.
