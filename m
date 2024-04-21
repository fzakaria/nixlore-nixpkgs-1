From: "the-furry-hubofeverything" <the-furry-hubofeverything@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blender: Switch to fetching source git instead of source tarball
Date: Sun, 21 Apr 2024 00:25:13 +0000
Message-ID: <304116.rc1573467985@nixpkgs.nixlore.dev>
In-Reply-To: <304116.rc1569760732@nixpkgs.nixlore.dev>
References: <304116@nixpkgs.nixlore.dev> <304116.rc1569760732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304116#discussion_r1573467985
X-GitHub-Login: the-furry-hubofeverything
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

Yeah, I am. I didn't really understand it before, but Blender now uses both. 

as per https://projects.blender.org/blender/blender/commit/3dc832a90415635c8387ba641d7722a9fd1e236c, they switched from SVN to git submodules with LFS.
