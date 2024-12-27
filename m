From: "the-sun-will-rise-tomorrow" <the-sun-will-rise-tomorrow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] playwright-test: Add PLAYWRIGHT_BROWSERS_PATH to build environment
Date: Fri, 27 Dec 2024 09:10:48 +0000
Message-ID: <368391.rc1898380597@nixpkgs.nixlore.dev>
In-Reply-To: <368391.rc1898377846@nixpkgs.nixlore.dev>
References: <368391@nixpkgs.nixlore.dev> <368391.rc1898377846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368391#discussion_r1898380597
X-GitHub-Login: the-sun-will-rise-tomorrow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/playwright/default.nix b/pkgs/development/python-modules/playwright/default.nix
> @@ -101,6 +112,9 @@ buildPythonPackage rec {
>        {
>          driver = playwright-driver;
>          browsers = playwright-driver.browsers;
> +        env = runCommand "playwright-env-test" {

I think this change will not apply to that test. There, we don't run Playwright from a derivation directly, but instead use `writePython3Bin` which will create a command that we will then run from outside later, with a different environment that won't have that variable.
