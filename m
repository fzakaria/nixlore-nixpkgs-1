From: "the-sun-will-rise-tomorrow" <the-sun-will-rise-tomorrow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] playwright-test: Add PLAYWRIGHT_BROWSERS_PATH to build environment
Date: Fri, 27 Dec 2024 10:09:38 +0000
Message-ID: <368391.rc1898414795@nixpkgs.nixlore.dev>
In-Reply-To: <368391.rc1898242192@nixpkgs.nixlore.dev>
References: <368391@nixpkgs.nixlore.dev> <368391.rc1898242192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368391#discussion_r1898414795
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

Actually I don't see any way to override the browser derivation.

I see that in https://github.com/NixOS/nixpkgs/pull/344614 the browsers were wrapped in `makeOverridable`, but that was so that a user can customize and use just the browsers (by setting `PLAYWRIGHT_BROWSERS_PATH` to point to them), not for building a Node or Python package that uses a different set of browsers in its wrapped scripts.

So, it looks like doing it that way was never possible, but we are not making it worse here.
