From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] python313Packages.evohome-async: 0.4.21 -> 1.0.2
Date: Sun, 02 Mar 2025 20:16:13 +0000
Message-ID: <380350.rc1976706992@nixpkgs.nixlore.dev>
In-Reply-To: <380350.r2652807243@nixpkgs.nixlore.dev>
References: <380350@nixpkgs.nixlore.dev> <380350.r2652807243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380350#discussion_r1976706992
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/evohome-async/default.nix b/pkgs/development/python-modules/evohome-async/default.nix
> @@ -20,13 +21,14 @@ buildPythonPackage rec {
> [...]
> -  nativeBuildInputs = [ hatchling ];
> +  build-system = [ hatchling ];
>  
> -  propagatedBuildInputs = [
> +  dependencies = [
>      aiohttp
> +    aiozoneinfo
>      click

click isn't mentioned in pyproject.toml but is used in the CLI. We should make an upstream PR to add it to pyproject.toml.
