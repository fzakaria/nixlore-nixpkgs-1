From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] froide: 0-unstable-2024-11-12 -> 0-unstable-2025-04-25
Date: Sun, 27 Apr 2025 11:20:33 +0000
Message-ID: <402061.rc2062598677@nixpkgs.nixlore.dev>
In-Reply-To: <402061.patch.3e428b78d5e3@nixpkgs.nixlore.dev>
References: <402061@nixpkgs.nixlore.dev> <402061.patch.3e428b78d5e3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402061#discussion_r2062598677
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-filingcabinet/default.nix b/pkgs/development/python-modules/django-filingcabinet/default.nix
> @@ -117,13 +124,19 @@ buildPythonPackage rec {
> [...]
> +    + lib.optionalString (!stdenv.hostPlatform.isRiscV) ''
> +      export PLAYWRIGHT_BROWSERS_PATH="${playwright-driver.browsers}"
> +    '';
>  
>    pythonImportsCheck = [ "filingcabinet" ];
>  
> +  # Playwright tests not supported on RiscV yet
> +  doCheck = !stdenv.hostPlatform.isRiscV64;

Shouldn't those check use availableOn instead?
