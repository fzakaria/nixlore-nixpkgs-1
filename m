From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] {alttpr-opentracker,am2rlauncher,avalonia-ilspy,clr-loader,dafny,formula,ilspycmd,inklecate,knossosnet}: update from .NET 6/7 to .NET 8
Date: Thu, 19 Dec 2024 10:25:58 +0000
Message-ID: <366067.rc1891570361@nixpkgs.nixlore.dev>
In-Reply-To: <366067.rc1890001948@nixpkgs.nixlore.dev>
References: <366067@nixpkgs.nixlore.dev> <366067.rc1890001948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366067#discussion_r1891570361
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/avalonia-ilspy/default.nix b/pkgs/applications/misc/avalonia-ilspy/default.nix
> @@ -84,8 +86,7 @@ buildDotnetModule rec {
>        ln -s $out/bin/ILSpy $out/Applications/ILSpy.app/Contents/MacOS/ILSpy
>      '';
>  
> -  dotnet-sdk = dotnetCorePackages.sdk_6_0;
> -  dotnet-runtime = dotnetCorePackages.runtime_6_0;
> +  dotnet-sdk = dotnetCorePackages.sdk_8_0;

I'd say it's necessary when using `combinePackages`, asp.net core or a newer runtime than the SDK provides.

If you like to be explicit about it you can specify the runtime manually, but it's not really necessary anymore, it used to be because it defaulted to `pkgs.dotnet-runtime`, but now it defaults to `dotnet-sdk.runtime`.
