From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Playwright: browser improvements, update
Date: Sun, 15 Sep 2024 13:48:09 +0000
Message-ID: <298944.rc1760051859@nixpkgs.nixlore.dev>
In-Reply-To: <298944.patch.01fd62f37ad2@nixpkgs.nixlore.dev>
References: <298944@nixpkgs.nixlore.dev> <298944.patch.01fd62f37ad2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298944#discussion_r1760051859
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/playwright/default.nix b/pkgs/development/python-modules/playwright/default.nix
> @@ -96,6 +97,7 @@ buildPythonPackage rec {
>      tests = {
>        driver = playwright-driver;
>        browsers = playwright-driver.browsers;
> +      inherit (nixosTests) playwright-python;

I am not familiar with this pattern of inheriting tests from nixosTests but it seems quite widespread so it's probably the correct way. @SuperSandro2000 do you confirm ?
