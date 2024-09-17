From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Playwright: browser improvements, update
Date: Tue, 17 Sep 2024 11:31:50 +0000
Message-ID: <298944.rc1763073951@nixpkgs.nixlore.dev>
In-Reply-To: <298944.patch.01fd62f37ad2@nixpkgs.nixlore.dev>
References: <298944@nixpkgs.nixlore.dev> <298944.patch.01fd62f37ad2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298944#discussion_r1763073951
X-GitHub-Login: SuperSandro2000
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

We could make this unconditional but whatever. Fine by me.
