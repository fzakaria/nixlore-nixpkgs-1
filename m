From: "the-sun-will-rise-tomorrow" <the-sun-will-rise-tomorrow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] playwright-test: Add PLAYWRIGHT_BROWSERS_PATH to build environment
Date: Fri, 27 Dec 2024 09:46:41 +0000
Message-ID: <368391.rc1898401918@nixpkgs.nixlore.dev>
In-Reply-To: <368391.rc1898242192@nixpkgs.nixlore.dev>
References: <368391@nixpkgs.nixlore.dev> <368391.rc1898242192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368391#discussion_r1898401918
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

Sorry, I don't mean the name, but whether we're using the definition from `pkgs` so that overrides apply. I think that if we want to make packages overridable with things like overlays or `overrideAttrs`, then we have to use `finalAttrs` or import ourselves and use that to refer to our package instead of using what we defined directly.

Let me try a few things...
