From: "the-sun-will-rise-tomorrow" <the-sun-will-rise-tomorrow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] playwright-test: Add PLAYWRIGHT_BROWSERS_PATH to build environment
Date: Fri, 27 Dec 2024 09:02:50 +0000
Message-ID: <368391.rc1898376556@nixpkgs.nixlore.dev>
In-Reply-To: <368391.rc1898242192@nixpkgs.nixlore.dev>
References: <368391@nixpkgs.nixlore.dev> <368391.rc1898242192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368391#discussion_r1898376556
X-GitHub-Login: the-sun-will-rise-tomorrow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/playwright/driver.nix b/pkgs/development/web/playwright/driver.nix
> @@ -191,9 +192,25 @@ let
>        runHook postInstall
>      '';
>  
> +    setupHook = writeText "setupHook.sh" ''
> +      addBrowsersPath () {
> +        export PLAYWRIGHT_BROWSERS_PATH="${playwright-core.passthru.browsers}"

Sure, you can override it as usual (by setting it in the environment before running the script).

I think overlays etc. should still work too? Or do we need to use `pkgs.playwright-driver` instead of the local `playwright-core` definition to pull in customizations? There's a few references to `playwright-core` already...
