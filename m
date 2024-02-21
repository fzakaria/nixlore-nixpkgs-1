From: "Samasaur1" <Samasaur1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lubelogger: init at 1.2.1
Date: Wed, 21 Feb 2024 21:27:35 +0000
Message-ID: <283610.rc1498332376@nixpkgs.nixlore.dev>
In-Reply-To: <283610.rc1498329828@nixpkgs.nixlore.dev>
References: <283610@nixpkgs.nixlore.dev> <283610.rc1498329828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283610#discussion_r1498332376
X-GitHub-Login: Samasaur1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lu/lubelogger/package.nix b/pkgs/by-name/lu/lubelogger/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +  projectFile = "CarCareTracker.sln";
> +  nugetDeps = ./deps.nix; # File generated with `nix-build -A package.passthru.fetch-deps`.
> +
> +  dotnet-sdk = dotnetCorePackages.sdk_8_0;
> +  dotnet-runtime = dotnetCorePackages.aspnetcore_8_0;
> +
> +  makeWrapperArgs = [
> +    "--set DOTNET_CONTENTROOT ${placeholder "out"}/lib/lubelog"

ack, I thought that instance of lubelog was coming from the repo itself, not from the nixpkgs name. will fix
