From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] dotnet: June 2025 releases
Date: Fri, 13 Jun 2025 13:07:58 +0000
Message-ID: <415968.rc2145057089@nixpkgs.nixlore.dev>
In-Reply-To: <415968.patch.82ae9f6854ae@nixpkgs.nixlore.dev>
References: <415968@nixpkgs.nixlore.dev> <415968.patch.82ae9f6854ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415968#discussion_r2145057089
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/grayjay/package.nix b/pkgs/by-name/gr/grayjay/package.nix
> @@ -114,7 +114,16 @@ buildDotnetModule (finalAttrs: {
>  
>    nugetDeps = ./deps.json;
>  
> -  dotnet-sdk = dotnetCorePackages.sdk_9_0;
> +  dotnet-sdk = dotnetCorePackages.sdk_9_0 // {

@samfundev this removes the nuget dependencies that are tied to specific runtime versions, so the package won't break when we update dotnet.
