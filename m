From: "purepani" <purepani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] buildDotnetModule: allow fetching nuget dependencies at compile time
Date: Mon, 27 May 2024 03:36:30 +0000
Message-ID: <314990.rc1615435680@nixpkgs.nixlore.dev>
In-Reply-To: <314990.patch.c4ea389051a9@nixpkgs.nixlore.dev>
References: <314990@nixpkgs.nixlore.dev> <314990.patch.c4ea389051a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314990#discussion_r1615435680
X-GitHub-Login: purepani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/dotnet/build-dotnet-module/default.nix b/pkgs/build-support/dotnet/build-dotnet-module/default.nix
> @@ -84,37 +95,46 @@
> [...]
>  , dotnet-runtime ? dotnetCorePackages.runtime_6_0
> -, ...
> -} @ args:
> +
> +, ... } @ args:
> +
> +assert projectFile == null -> throw "Defining the `projectFile` attribute is required. This is usually an `.csproj`, or `.sln` file.";
> +assert (nugetDeps != null && nugetSha256 != null) -> throw "The attributes `nugetDeps` and 'nugetSha256' are mutually exclusive!";

Triggers with buildDotnetGlobalTools since it passes through the same attr.
