From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.pygame: unbreak
Date: Wed, 01 May 2024 15:28:30 +0000
Message-ID: <304471.rc1586424535@nixpkgs.nixlore.dev>
In-Reply-To: <304471.patch.e04c4fc35049@nixpkgs.nixlore.dev>
References: <304471@nixpkgs.nixlore.dev> <304471.patch.e04c4fc35049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304471#discussion_r1586424535
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pygame/default.nix b/pkgs/development/python-modules/pygame/default.nix
> @@ -64,6 +64,8 @@ buildPythonPackage rec {
>    ];
>  
>    postPatch = ''
> +    substituteInPlace buildconfig/config_{unix,darwin}.py \
> +      --replace-fail 'from distutils' 'from setuptools._distutils'

Should we use this patch instead?
https://github.com/pygame/pygame/commit/6038e7d6583a7a25fcc6e15387cf6240e427e5a7
