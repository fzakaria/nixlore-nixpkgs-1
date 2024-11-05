From: "itepastra" <itepastra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_geolite-legacy:_20230901_=E2=86=92_20240720?=
Date: Tue, 05 Nov 2024 08:02:04 +0000
Message-ID: <353668.rc1828892511@nixpkgs.nixlore.dev>
In-Reply-To: <353668.patch.e395252057a9@nixpkgs.nixlore.dev>
References: <353668@nixpkgs.nixlore.dev> <353668.patch.e395252057a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353668#discussion_r1828892511
X-GitHub-Login: itepastra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/misc/geolite-legacy/default.nix b/pkgs/data/misc/geolite-legacy/default.nix
> @@ -1,27 +1,28 @@
> [...]
> -    mkdir -p $out/share
> -    mv usr/share/GeoIP $out/share
> +    mkdir -p $out/share/GeoIP
> +    cp ${geoip}/usr/share/GeoIP/*.dat $out/share/GeoIP
> +    cp ${extra}/usr/share/GeoIP/*.dat $out/share/GeoIP
>    '';
>  
>    meta = with lib; {

This `with lib;` is now considered bad practice iirc, can you remove it and just write `lib.` where it's necessary
