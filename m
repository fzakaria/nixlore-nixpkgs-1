From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.tinygrad: 0.9.2 -> 0.10.0
Date: Thu, 21 Nov 2024 15:09:04 +0000
Message-ID: <357177.rc1852321241@nixpkgs.nixlore.dev>
In-Reply-To: <357177.patch.fedd9d123012@nixpkgs.nixlore.dev>
References: <357177@nixpkgs.nixlore.dev> <357177.patch.fedd9d123012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357177#discussion_r1852321241
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tinygrad/default.nix b/pkgs/development/python-modules/tinygrad/default.nix
> @@ -209,7 +213,10 @@ buildPythonPackage rec {
> [...]
>      license = lib.licenses.mit;
>      maintainers = with lib.maintainers; [ GaetanLepage ];
> -    # Requires unpackaged pyobjc-framework-libdispatch and pyobjc-framework-metal
> -    broken = stdenv.hostPlatform.isDarwin;
> +    badPlatforms = [
> +      # Requires unpackaged pyobjc-framework-libdispatch and pyobjc-framework-metal
> +      "aarch64-darwin"
> +      "x86_64-darwin"

This should be `lib.systems.inspect.predicates.isDarwin`
