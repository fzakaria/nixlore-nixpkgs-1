From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] dotnet: add override mechanism for nuget packages
Date: Sat, 07 Sep 2024 01:55:46 +0000
Message-ID: <339953.rc1747863452@nixpkgs.nixlore.dev>
In-Reply-To: <339953.patch.e5cb52bd58b8@nixpkgs.nixlore.dev>
References: <339953@nixpkgs.nixlore.dev> <339953.patch.e5cb52bd58b8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339953#discussion_r1747863452
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dotnet/default.nix b/pkgs/development/compilers/dotnet/default.nix
> @@ -51,6 +51,13 @@ makeScopeWithSplicing' {
> [...]
>        nugetPackageHook = callPackage ./nuget-package-hook.nix {};
>  
> +      buildDotnetModule = callPackage ../../../build-support/dotnet/build-dotnet-module { };
> +      buildDotnetGlobalTool = callPackage ../../../build-support/dotnet/build-dotnet-global-tool { };
> +
> +      mkNugetSource = callPackage ../../../build-support/dotnet/make-nuget-source { };
> +      mkNugetDeps = callPackage ../../../build-support/dotnet/make-nuget-deps { };
> +      fetchNupkg = callPackage ../../../build-support/dotnet/fetch-nupkg { };

We can leave this for later, but it'd be nice to document these so people know what they are and what they do
