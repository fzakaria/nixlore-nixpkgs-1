From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kanata: add support for darwin platforms
Date: Thu, 18 Jan 2024 22:54:55 +0000
Message-ID: <281437.rc1458060541@nixpkgs.nixlore.dev>
In-Reply-To: <281437.rc1458053619@nixpkgs.nixlore.dev>
References: <281437@nixpkgs.nixlore.dev> <281437.rc1458053619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281437#discussion_r1458060541
X-GitHub-Login: jian-lin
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

Upstream supports windows as well.  However, I am not sure how to deal with windows in Nixpkgs.

On `unix` vs `all`, I find that the manual [says][1]:

> In general it is preferable to set `meta.platforms = lib.platforms.all` and then exclude (using `badPlatforms`) any platforms on which the package is known not to build

[1]: https://nixos.org/manual/nixpkgs/unstable/#var-meta-badPlatforms
