From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] scarab: .NET 6 -> 8
Date: Wed, 04 Dec 2024 13:33:15 +0000
Message-ID: <361251.rc1869507209@nixpkgs.nixlore.dev>
In-Reply-To: <361251.patch.492818a9e38e@nixpkgs.nixlore.dev>
References: <361251@nixpkgs.nixlore.dev> <361251.patch.492818a9e38e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361251#discussion_r1869507209
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sc/scarab/package.nix b/pkgs/by-name/sc/scarab/package.nix
> @@ -15,21 +15,20 @@ buildDotnetModule rec {
> [...]
>  
> -  preConfigureNuGet = ''
> -    # This should really be in the upstream nuget.config
> -    dotnet nuget add source https://api.nuget.org/v3/index.json \
> -      -n nuget.org --configfile NuGet.Config
> +  postPatch = ''
> +    substituteInPlace Scarab/Scarab.csproj Scarab.Tests/Scarab.Tests.csproj \
> +      --replace-fail 'net6.0' 'net8.0'

could this be done with `dotnetFlags = [ "-p:TargetFramework=net8.0" ];` ?
