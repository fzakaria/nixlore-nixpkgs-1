From: "the-sun-will-rise-tomorrow" <the-sun-will-rise-tomorrow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] playwright-test: Add PLAYWRIGHT_BROWSERS_PATH to build environment
Date: Fri, 27 Dec 2024 10:16:56 +0000
Message-ID: <368391.rc1898419079@nixpkgs.nixlore.dev>
In-Reply-To: <368391.rc1898242192@nixpkgs.nixlore.dev>
References: <368391@nixpkgs.nixlore.dev> <368391.rc1898242192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368391#discussion_r1898419079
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

> Is it possible to override this var? if user wants to run his script with different browsers path

Actually forgot about the case if the user sets the variable before running `nix-shell` (and doesn't use `--pure`). Changed it so we set it only if it's unset.
