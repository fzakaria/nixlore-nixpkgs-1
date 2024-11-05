From: "itepastra" <itepastra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_geolite-legacy:_20230901_=E2=86=92_20240720?=
Date: Tue, 05 Nov 2024 09:07:59 +0000
Message-ID: <353668.rc1828983992@nixpkgs.nixlore.dev>
In-Reply-To: <353668.patch.e395252057a9@nixpkgs.nixlore.dev>
References: <353668@nixpkgs.nixlore.dev> <353668.patch.e395252057a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353668#discussion_r1828983992
X-GitHub-Login: itepastra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/misc/geolite-legacy/default.nix b/pkgs/data/misc/geolite-legacy/default.nix
> @@ -1,34 +1,40 @@
> [...]
>      description = "GeoLite Legacy IP geolocation databases";
>      homepage = "https://mailfud.org/geoip-legacy/";
> -    license = licenses.cc-by-sa-40;
> -    platforms = platforms.all;
> -    maintainers = with maintainers; [ fpletz ];
> +    license = lib.licenses.cc-by-sa-40;
> +    platforms = lib.platforms.all;
> +    maintainers = [ lib.maintainers.fpletz ];

Sorry if I wasn't clear, you can still do this, keeps it more readable when more maintainers are added
```suggestion
    maintainers = with lib.maintainers; [ fpletz ];
```
