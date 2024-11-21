From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.tinygrad: 0.9.2 -> 0.10.0
Date: Thu, 21 Nov 2024 13:17:17 +0000
Message-ID: <357177.rc1852046351@nixpkgs.nixlore.dev>
In-Reply-To: <357177.rc1852013027@nixpkgs.nixlore.dev>
References: <357177@nixpkgs.nixlore.dev> <357177.rc1852013027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357177#discussion_r1852046351
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tinygrad/default.nix b/pkgs/development/python-modules/tinygrad/default.nix
> @@ -209,7 +213,10 @@ buildPythonPackage rec {
>      changelog = "https://github.com/tinygrad/tinygrad/releases/tag/v${version}";
>      license = lib.licenses.mit;
>      maintainers = with lib.maintainers; [ GaetanLepage ];
> -    # Requires unpackaged pyobjc-framework-libdispatch and pyobjc-framework-metal
> -    broken = stdenv.hostPlatform.isDarwin;
> +    badPlatforms = [

I heard that this was preferred on the Full Time Nix podcast.
@RossComputerGuy recommended `badPlatforms` over `broken` ([from 45:40 to ~49:00](https://fulltimenix.com/episodes/tristan-ross)).
