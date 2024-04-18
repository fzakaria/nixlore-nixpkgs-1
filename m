From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blender: Switch to fetching source git instead of source tarball
Date: Thu, 18 Apr 2024 22:55:00 +0000
Message-ID: <304116.rc1571481801@nixpkgs.nixlore.dev>
In-Reply-To: <304116.rc1569760732@nixpkgs.nixlore.dev>
References: <304116@nixpkgs.nixlore.dev> <304116.rc1569760732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304116#discussion_r1571481801
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/blender/default.nix b/pkgs/applications/misc/blender/default.nix
> @@ -101,10 +102,30 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +  ];
> +
> +  sourceRoot = "source";
> +
> +  prePatch = ''
> +    mkdir scripts/addons
> +    cp -Rv --no-preserve=all ../addons/* scripts/addons
> +  '';

It seems you’re conflating LFS and submodules?
