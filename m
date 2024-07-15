From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] playwright: package with buildNpmPackage
Date: Mon, 15 Jul 2024 10:51:52 +0000
Message-ID: <302759.rc1677640248@nixpkgs.nixlore.dev>
In-Reply-To: <302759.patch.4519015fd06f@nixpkgs.nixlore.dev>
References: <302759@nixpkgs.nixlore.dev> <302759.patch.4519015fd06f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302759#discussion_r1677640248
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/playwright/update.sh b/pkgs/development/python-modules/playwright/update.sh
> @@ -1,35 +1,54 @@
> [...]
> -fetch_driver_arch() {
> -  nix-prefetch-url "https://playwright.azureedge.net/builds/driver/playwright-${driver_version}-${1}.zip"
> -}
> +update-source-version playwright-driver "$driver_version"
> +update-source-version python3Packages.playwright "$version"
> +
> +# Update package-lock.json files for all npm deps that are built in playwright
> +# TODO: skip if update-source-version reported the same version

That's not checked yet, I believe?
