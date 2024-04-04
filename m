From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] dotnetCorePackages.dotnet_9.vmr: 9.0.0-preview.1 -> 9.0.0-preview.2
Date: Thu, 04 Apr 2024 14:22:34 +0000
Message-ID: <301546.rc1551785613@nixpkgs.nixlore.dev>
In-Reply-To: <301546.rc1551694683@nixpkgs.nixlore.dev>
References: <301546@nixpkgs.nixlore.dev> <301546.rc1551694683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301546#discussion_r1551785613
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dotnet/vmr.nix b/pkgs/development/compilers/dotnet/vmr.nix
> @@ -276,6 +309,11 @@ in stdenv.mkDerivation rec {
>      runHook postConfigure
>    '';
>  
> +  postConfigure = lib.optionalString (lib.versionAtLeast version "9") ''
> +    # see patch-npm-packages.proj
> +    typeset -f isScript patchShebangs > src/aspnetcore/patch-shebangs.sh

I think referencing by path in nixpkgs would be better because those are less likely to change than their internal implementations, which would then be a silent breakage as we're depending on their implementation to pick what functions we put in `patch-shebangs.sh`.

And also they'd break at eval time, not build time, so the earlier the better imo.
