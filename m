From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] scarab: .NET 6 -> 8
Date: Wed, 04 Dec 2024 15:52:44 +0000
Message-ID: <361251.rc1869836021@nixpkgs.nixlore.dev>
In-Reply-To: <361251.rc1869507209@nixpkgs.nixlore.dev>
References: <361251@nixpkgs.nixlore.dev> <361251.rc1869507209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361251#discussion_r1869836021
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

Hmm, I played with it a bit, but I don't really understand why that's broken.  I'll try to investigate more in the future.  Thanks for checking.
