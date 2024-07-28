From: "nixf-tidy-review" <nixf-tidy-review@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] dotnet: use unpacked packages in store
Date: Sun, 28 Jul 2024 15:21:35 +0000
Message-ID: <327651.rc1694268372@nixpkgs.nixlore.dev>
In-Reply-To: <327651.patch.d3ca5027fabc@nixpkgs.nixlore.dev>
References: <327651@nixpkgs.nixlore.dev> <327651.patch.d3ca5027fabc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327651#discussion_r1694268372
X-GitHub-Login: nixf-tidy-review
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dotnet/stage0.nix b/pkgs/development/compilers/dotnet/stage0.nix
> @@ -21,21 +21,24 @@ let
>    mkPackages = callPackage ./packages.nix;
>    mkVMR = callPackage ./vmr.nix;
>  
> -  dotnetSdk = pkgsBuildHost.callPackage bootstrapSdk {};
> -
> -  patchNupkgs = pkgsBuildHost.callPackage ./patch-nupkgs.nix {};
> +  dotnetSdk = callPackage bootstrapSdk {};

definition `deps` is not used
