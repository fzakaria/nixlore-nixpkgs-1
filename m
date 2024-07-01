From: "friedow" <friedow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] wrangler: init at 3.62.0
Date: Mon, 01 Jul 2024 05:19:07 +0000
Message-ID: <322573.rc1660471671@nixpkgs.nixlore.dev>
In-Reply-To: <322573.patch.876c65c424b8@nixpkgs.nixlore.dev>
References: <322573@nixpkgs.nixlore.dev> <322573.patch.876c65c424b8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322573#discussion_r1660471671
X-GitHub-Login: friedow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/node-packages/overrides.nix b/pkgs/development/node-packages/overrides.nix
> @@ -457,7 +457,7 @@ final: prev: {
>          version = workerdVersion;
>          src = fetchurl {
>            url = "https://registry.npmjs.org/@cloudflare/workerd-linux-64/-/workerd-linux-64-${workerdVersion}.tgz";
> -          sha512 = "sha512-E8mj+HPBryKwaJAiNsYzXtVjKCL0KvUBZbtxJxlWM4mLSQhT+uwGT3nydb/hFY59rZnQgZslw0oqEWht5TEYiQ==";
> +          sha512 = "sha512-2zDcadR7+Gs9SjcMXmwsMji2Xs+yASGNA2cEHDuFc4NMUup+eL1mkzxc/QzvFjyBck98e92rBjMZt2dVscpGKg==";

This broke because of the way wrangler is updated. Every time you run the [generate.sh](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/node-packages/node-packages.json) it will update the [lock file](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/node-packages/node-packages.nix) which potentially breaks this package because this hash is not updated. Furthermore, using the [node-packages.json](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/node-packages/node-packages.json) file is the "old" way to maintain node packages in nix.

Therefore I'd prefer a fix where you use `buildNpmPackage` (the "new" way) to build this as a standalone package, add yourself as a maintainer for the package, remove it from the [node-packages.json](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/node-packages/node-packages.json) and remove these overrides here. This would be a change very similar to the one I did for the [vue-language-server](https://github.com/NixOS/nixpkgs/pull/319134), so you can take inspiration from there.

This has several benefits:
- it does not break the package whenever some other package updates the central lock file
- package updates can be done automatically by @r-ryantm
- the package has a clear maintainer
