From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] {alttpr-opentracker,am2rlauncher,avalonia-ilspy,clr-loader,dafny,formula,ilspycmd,inklecate,knossosnet}: update from .NET 6/7 to .NET 8
Date: Thu, 19 Dec 2024 16:11:43 +0000
Message-ID: <366067.rc1892621981@nixpkgs.nixlore.dev>
In-Reply-To: <366067.rc1890031313@nixpkgs.nixlore.dev>
References: <366067@nixpkgs.nixlore.dev> <366067.rc1890031313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366067#discussion_r1892621981
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fo/formula/package.nix b/pkgs/by-name/fo/formula/package.nix
> @@ -18,7 +18,9 @@ buildDotnetModule rec {
>      sha256 = "sha256-2ulv//YV3OqrfFltgUCeDe4rOPC0qqJ+80/D2lIoih8=";
>    };
>  
> -  dotnet-sdk = dotnetCorePackages.sdk_6_0;
> +  patches = [ ./dotnet-8-upgrade.patch ];
> +
> +  dotnet-sdk = dotnetCorePackages.sdk_8_0;
>    nugetDeps = ./nuget.nix;

Don't plan to rename the dependencies file, the name doesn't really matter imo.
