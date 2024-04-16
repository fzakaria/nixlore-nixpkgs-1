From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] dotnet: update dotnet 6/7/8 with april 2024 updates
Date: Tue, 16 Apr 2024 16:50:01 +0000
Message-ID: <304385.rc1567678831@nixpkgs.nixlore.dev>
In-Reply-To: <304385.patch.5518ca209832@nixpkgs.nixlore.dev>
References: <304385@nixpkgs.nixlore.dev> <304385.patch.5518ca209832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304385#discussion_r1567678831
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ga/garnet/package.nix b/pkgs/by-name/ga/garnet/package.nix
> @@ -19,8 +23,7 @@ buildDotnetModule {
>    projectFile = "main/GarnetServer/GarnetServer.csproj";
>    nugetDeps = ./deps.nix;
>  
> -  dotnet-sdk = dotnetCorePackages.sdk_8_0;
> -  dotnet-runtime = dotnetCorePackages.runtime_8_0;
> +  inherit dotnet-sdk dotnet-runtime;

```suggestion
  dotnet-sdk = with dotnetCorePackages; combinePackages [ sdk_6_0 sdk_7_0 sdk_8_0 ];
  dotnet-runtime = dotnetCorePackages.runtime_8_0;
```
