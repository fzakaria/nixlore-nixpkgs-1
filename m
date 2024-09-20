From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Playwright: browser improvements, update
Date: Fri, 20 Sep 2024 10:56:32 +0000
Message-ID: <298944.rc1768404406@nixpkgs.nixlore.dev>
In-Reply-To: <298944.rc1763073951@nixpkgs.nixlore.dev>
References: <298944@nixpkgs.nixlore.dev> <298944.rc1763073951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298944#discussion_r1768404406
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/playwright/default.nix b/pkgs/development/python-modules/playwright/default.nix
> @@ -93,10 +94,14 @@ buildPythonPackage rec {
> [...]
> -      browsers = playwright-driver.browsers;
> -    };
> +    tests =
> +      {
> +        driver = playwright-driver;
> +        browsers = playwright-driver.browsers;
> +      }
> +      // lib.optionalAttrs stdenv.isLinux {

I think it won't hurt to be explicit about supported platforms. :)
