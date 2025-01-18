From: "vale981" <vale981@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] immich: 1.123.0 -> 1.124.2
Date: Sat, 18 Jan 2025 01:35:20 +0000
Message-ID: <371942.rc1920923066@nixpkgs.nixlore.dev>
In-Reply-To: <371942.rc1920922702@nixpkgs.nixlore.dev>
References: <371942@nixpkgs.nixlore.dev> <371942.rc1920922702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371942#discussion_r1920923066
X-GitHub-Login: vale981
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/im/immich/package.nix b/pkgs/by-name/im/immich/package.nix
> @@ -181,7 +180,20 @@ buildNpmPackage' {
> [...]
> +  '';
> +
>    preBuild = ''
> +    unset SHARP_IGNORE_GLOBAL_LIBVIPS
> +    export SHARP_FORCE_GLOBAL_LIBVIPS=1
> +
> +    rm -r node_modules/node-addon-api
> +    rm -r node_modules/**/node-addon-api

the thing is that the hook doesn't know about that...

with renaming preConfigure to prePatch, I get it to build but then it fails with
```
       > Finished npmBuildHook
       > Running phase: glibPreInstallPhase
       > Running phase: glibPreInstallPhase
       > Running phase: installPhase
       > npm error code ENOTCACHED
       > npm error request to https://registry.npmjs.org/node-addon-api/-/node-addon-api-5.1.0.tgz failed: cache mode is 'only-if-cached' but no cached response is available.
       > npm error A complete log of this run can be found in: /build/.npm/_logs/2025-01-18T01_34_28_575Z-debug-0.log
       For full logs, run 'nix log /nix/store/l1jg60arlbd2y1v7bi10hj7lcqfqh8gq-immich-1.124.2.drv'.
```
