From: "raphaelr" <raphaelr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] draft: treewide: dotnet reorg: dotnet-sdk -> dotnet
Date: Thu, 15 Feb 2024 14:05:15 +0000
Message-ID: <286134.rc1491060800@nixpkgs.nixlore.dev>
In-Reply-To: <286134.patch.319bc14b1b61@nixpkgs.nixlore.dev>
References: <286134@nixpkgs.nixlore.dev> <286134.patch.319bc14b1b61@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286134#discussion_r1491060800
X-GitHub-Login: raphaelr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -915,30 +915,22 @@ with pkgs;
> [...]
> -  dotnet-sdk = dotnetCorePackages.sdk_6_0;
> -  dotnet-runtime = dotnetCorePackages.runtime_6_0;
> -  dotnet-aspnetcore = dotnetCorePackages.aspnetcore_6_0;
> -
> -  buildDotnetModule = callPackage ../build-support/dotnet/build-dotnet-module { };
> -  nuget-to-nix = callPackage ../build-support/dotnet/nuget-to-nix { };
> +  buildDotnetModule = callPackage ../build-support/dotnet/build-dotnet-module { dotnetPackages = dotnetPackages_6; };
> +  nuget-to-nix = callPackage ../build-support/dotnet/nuget-to-nix { dotnetPackages = dotnetPackages_6; };

One question, I don't have strong feelings about this in either direction: What is the use case for having a top-level `buildDotnetModule`, `nuget-to-nix`, and `buildDotnetGlobalTool`?
