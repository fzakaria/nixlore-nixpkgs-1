From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nexusmods-app: run tests in a passthru
Date: Tue, 01 Jul 2025 10:44:21 +0000
Message-ID: <421459.rc2177210967@nixpkgs.nixlore.dev>
In-Reply-To: <421459.patch.3a661a77f76e@nixpkgs.nixlore.dev>
References: <421459@nixpkgs.nixlore.dev> <421459.patch.3a661a77f76e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421459#discussion_r2177210967
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/nexusmods-app/package.nix b/pkgs/by-name/ne/nexusmods-app/package.nix
> @@ -118,7 +118,12 @@ buildDotnetModule (finalAttrs: {
> [...]
>  
> -  doCheck = true;
> +  # Avoid running `dotnet test` in the main package:
> +  # - The test-suite is slow
> +  # - Some tests fail intermittently
> +  # - The package is often uncached; especially the unfree variant
> +  # - We can enable tests in a `passthru.tests` override
> +  doCheck = false;

Should we make this a parameter, `doCheck ? false`? Then it's easy to override from the command line.
