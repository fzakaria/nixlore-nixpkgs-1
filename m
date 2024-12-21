From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python312Packages.mlx: upgrade and fix build
Date: Sat, 21 Dec 2024 17:52:40 +0000
Message-ID: <367011.rc1894664187@nixpkgs.nixlore.dev>
In-Reply-To: <367011.patch.eeffd96dbd1f@nixpkgs.nixlore.dev>
References: <367011@nixpkgs.nixlore.dev> <367011.patch.eeffd96dbd1f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367011#discussion_r1894664187
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openmpi/package.nix b/pkgs/by-name/op/openmpi/package.nix
> @@ -96,6 +95,7 @@ stdenv.mkDerivation (finalAttrs: {
>        ucc
>      ]
>      ++ lib.optionals cudaSupport [ cudaPackages.cuda_cudart ]
> +    ++ lib.optionals enablePRRTE [ prrte ]

This should be part of the changes to the `openmpi` changes in the previous commit.
