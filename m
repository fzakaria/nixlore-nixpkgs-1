From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dotnet: improve EOL evaluation errors
Date: Tue, 10 Dec 2024 23:29:50 +0000
Message-ID: <363439.rc1879069299@nixpkgs.nixlore.dev>
In-Reply-To: <363439.rc1879020163@nixpkgs.nixlore.dev>
References: <363439@nixpkgs.nixlore.dev> <363439.rc1879020163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363439#discussion_r1879069299
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dotnet/build-dotnet.nix b/pkgs/development/compilers/dotnet/build-dotnet.nix
> @@ -194,19 +194,27 @@ mkWrapper type (
> [...]
> -          [
> -            ./update.sh
> -            majorVersion
> -          ];
> -      };
> +      // lib.optionalAttrs (type == "sdk") (
> +        let
> +          overridePackage = builtins.seq finalAttrs.finalPackage.drvPath;

Yeah, good call on both points.  'override' came from a previous attempt which did actually override the nuget packages.

I've addressed this in latest.
