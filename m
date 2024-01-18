From: "bmanuel" <bmanuel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kanata: add support for darwin platforms
Date: Thu, 18 Jan 2024 23:12:47 +0000
Message-ID: <281437.rc1458071852@nixpkgs.nixlore.dev>
In-Reply-To: <281437.rc1458053619@nixpkgs.nixlore.dev>
References: <281437@nixpkgs.nixlore.dev> <281437.rc1458053619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281437#discussion_r1458071852
X-GitHub-Login: bmanuel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/kanata/default.nix b/pkgs/tools/system/kanata/default.nix
> @@ -28,7 +37,7 @@ rustPlatform.buildRustPackage rec {
>      homepage = "https://github.com/jtroo/kanata";
>      license = licenses.lgpl3Only;
>      maintainers = with maintainers; [ linj ];
> -    platforms = platforms.linux;
> +    platforms = platforms.all;

I intended to only add darwin support since I don't have any way to test that windows can actually build the package. I am happy to leave `platforms.all`, but I don't want to increase the support burden if it will be completely untested.
