From: "kalekseev" <kalekseev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] playwright-test: Add PLAYWRIGHT_BROWSERS_PATH to build environment
Date: Fri, 27 Dec 2024 09:12:29 +0000
Message-ID: <368391.rc1898382764@nixpkgs.nixlore.dev>
In-Reply-To: <368391.rc1898242192@nixpkgs.nixlore.dev>
References: <368391@nixpkgs.nixlore.dev> <368391.rc1898242192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368391#discussion_r1898382764
X-GitHub-Login: kalekseev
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

Playwright package named `core` but in nixpkgs it was named `driver` initially and we keep it for backward compatibility. Would be nice to migrate to `core` eventually but at the moment playwright PRs are waiting for months before someone review and merge them so let's use `driver`
