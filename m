From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] dotnetCorePackages.dotnet_9.vmr: 9.0.0-preview.1 -> 9.0.0-preview.2
Date: Fri, 05 Apr 2024 17:31:20 +0000
Message-ID: <301546.rc1554039391@nixpkgs.nixlore.dev>
In-Reply-To: <301546.rc1551694683@nixpkgs.nixlore.dev>
References: <301546@nixpkgs.nixlore.dev> <301546.rc1551694683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301546#discussion_r1554039391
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

The problem is it's in `pkgs/stdenv/generic/setup.sh`.  So would we source the whole thing in a shell script?  It does a lot of stuff, and in theory it might not be correct on all platforms.
