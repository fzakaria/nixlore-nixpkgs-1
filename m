From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lumafly: use dotnet sdk 9 as sdk 7 has been marked insecure
Date: Wed, 11 Dec 2024 10:10:10 +0000
Message-ID: <360640.rc1879767453@nixpkgs.nixlore.dev>
In-Reply-To: <360640.patch.3f89fb0eace4@nixpkgs.nixlore.dev>
References: <360640@nixpkgs.nixlore.dev> <360640.patch.3f89fb0eace4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360640#discussion_r1879767453
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lu/lumafly/package.nix b/pkgs/by-name/lu/lumafly/package.nix
> @@ -17,15 +17,21 @@ buildDotnetModule rec {
> [...]
> +  '';
> +
>    projectFile = "Lumafly/Lumafly.csproj";
>  
>    nugetDeps = ./deps.nix;
>  
> -  dotnet-sdk = dotnetCorePackages.sdk_7_0;
> +  dotnet-sdk = dotnetCorePackages.sdk_9_0;

Not sure if this should be set with `selfContainedBuild = true`
```suggestion
  dotnet-sdk = dotnetCorePackages.sdk_9_0;
  dotnet-runtime = dotnetCorePackages.sdk_9_0;
```
