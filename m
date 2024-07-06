From: "kalekseev" <kalekseev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] playwright: package with buildNpmPackage
Date: Sat, 06 Jul 2024 08:46:09 +0000
Message-ID: <302759.rc1667331993@nixpkgs.nixlore.dev>
In-Reply-To: <302759.rc1584703688@nixpkgs.nixlore.dev>
References: <302759@nixpkgs.nixlore.dev> <302759.rc1584703688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302759#discussion_r1667331993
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

the bundles built here https://github.com/microsoft/playwright/blob/b2bda9fce2a7e50f6c51e66321802a574bbb2541/utils/build/build.js#L264-L276
 then imported in core for example here  https://github.com/microsoft/playwright/blob/b2bda9fce2a7e50f6c51e66321802a574bbb2541/packages/playwright-core/src/zipBundle.ts#L17
