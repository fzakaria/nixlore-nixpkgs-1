From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] dotnetCorePackages.dotnet_9.vmr: 9.0.0-preview.1 -> 9.0.0-preview.2
Date: Thu, 04 Apr 2024 13:30:51 +0000
Message-ID: <301546.rc1551694683@nixpkgs.nixlore.dev>
In-Reply-To: <301546.patch.62801bb1ec7c@nixpkgs.nixlore.dev>
References: <301546@nixpkgs.nixlore.dev> <301546.patch.62801bb1ec7c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301546#discussion_r1551694683
X-GitHub-Login: corngood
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

This feels wrong, but I couldn't think of a better way.
