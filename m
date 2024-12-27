From: "kalekseev" <kalekseev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] playwright-test: Add PLAYWRIGHT_BROWSERS_PATH to build environment
Date: Fri, 27 Dec 2024 09:05:23 +0000
Message-ID: <368391.rc1898377846@nixpkgs.nixlore.dev>
In-Reply-To: <368391.patch.a1952a6083d1@nixpkgs.nixlore.dev>
References: <368391@nixpkgs.nixlore.dev> <368391.patch.a1952a6083d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368391#discussion_r1898377846
X-GitHub-Login: kalekseev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/playwright/default.nix b/pkgs/development/python-modules/playwright/default.nix
> @@ -101,6 +112,9 @@ buildPythonPackage rec {
>        {
>          driver = playwright-driver;
>          browsers = playwright-driver.browsers;
> +        env = runCommand "playwright-env-test" {

we already have playwright test that uses python package, I guess we can remove this var in it https://github.com/nixos/nixpkgs/blob/26713f779299cd4688ef2f35e7f19cbc2e207f79/nixos/tests/playwright-python.nix#L15 to test the setupHook
