From: "kalekseev" <kalekseev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] playwright: package with buildNpmPackage
Date: Sun, 02 Jun 2024 13:58:10 +0000
Message-ID: <302759.rc1623426489@nixpkgs.nixlore.dev>
In-Reply-To: <302759.rc1584703688@nixpkgs.nixlore.dev>
References: <302759@nixpkgs.nixlore.dev> <302759.rc1584703688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302759#discussion_r1623426489
X-GitHub-Login: kalekseev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/playwright/driver.nix b/pkgs/development/web/playwright/driver.nix
> @@ -1,76 +1,149 @@
> [...]
> +      chmod +w packages/playwright/bundles/expect
> +      ln -s ${expect-bundle}/node_modules packages/playwright/bundles/expect/node_modules
> +      chmod +w packages/playwright/bundles/utils
> +      ln -s ${utils-bundle}/node_modules packages/playwright/bundles/utils/node_modules
> +      chmod +w packages/playwright-core/bundles/utils
> +      ln -s ${utils-bundle-core}/node_modules packages/playwright-core/bundles/utils/node_modules
> +      chmod +w packages/playwright-core/bundles/zip
> +      ln -s ${zip-bundle}/node_modules packages/playwright-core/bundles/zip/node_modules

Build scripts builds multiple packages in the repository, we need to build each of them using `buildNpmPackage`.
