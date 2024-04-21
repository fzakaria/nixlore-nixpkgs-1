From: "szlend" <szlend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] postgresql: split -lib and -dev outputs cleanly
Date: Sun, 21 Apr 2024 06:59:42 +0000
Message-ID: <294504.rc1573643578@nixpkgs.nixlore.dev>
In-Reply-To: <294504.rc1573339414@nixpkgs.nixlore.dev>
References: <294504@nixpkgs.nixlore.dev> <294504.rc1573339414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294504#discussion_r1573643578
X-GitHub-Login: szlend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/psycopg2/default.nix b/pkgs/development/python-modules/psycopg2/default.nix
> @@ -65,7 +65,7 @@ buildPythonPackage rec {
>      "psycopg2"
>    ];
>  
> -  disallowedReferences = lib.optionals (stdenv.buildPlatform != stdenv.hostPlatform) [ buildPackages.postgresql ];
> +  disallowedReferences = lib.optionals (stdenv.buildPlatform != stdenv.hostPlatform) [ buildPackages.libpq ];

For example something like this:
```nix
libpq = (postgresql_latest.override { systemdSupport = false; }).overrideAttrs (prev: {
  meta = prev.meta // { outputsToInstall = [ "lib" ]; };
});
```

This way the default output only includes `lib`:
```
nix build -f . pkgsCross.aarch64-multiplatform.libpq -L --print-out-paths
/nix/store/gj14qvx3194csxg3bcdc4bmsdrl6kqzn-postgresql-aarch64-unknown-linux-gnu-16.2-lib
```

Unless it's included as an build input, in which case `dev` is still available and included.


Though, it still defaults to `out` when converting it into a string, so maybe this needs more work:
```
$ nix eval -f . pkgsCross.aarch64-multiplatform.libpq.outPath
"/nix/store/2yg77kp2dmi5vfsrcs8rqyjzqrhc692h-postgresql-aarch64-unknown-linux-gnu-16.2"
```
