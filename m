From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vagrant: 2.4.1 -> 2.4.3
Date: Fri, 06 Dec 2024 00:57:16 +0000
Message-ID: <362117.rc1872408122@nixpkgs.nixlore.dev>
In-Reply-To: <362117.patch.dcc9178b19b9@nixpkgs.nixlore.dev>
References: <362117@nixpkgs.nixlore.dev> <362117.patch.dcc9178b19b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362117#discussion_r1872408122
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/va/vagrant/package.nix b/pkgs/by-name/va/vagrant/package.nix
> @@ -118,6 +118,6 @@ in buildRubyGem rec {
>      license = licenses.bsl11;
>      maintainers = with maintainers; [ tylerjl ];
>      platforms = with platforms; linux ++ darwin;
> -    broken = true; # build fails on darwin and linux
> +    broken = stdenv.hostPlatform.isDarwin;

I tested that this builds and runs on Darwin, so we can remove this.
