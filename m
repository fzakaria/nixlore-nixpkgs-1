From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] httptoolkit{,-server}: init at 1.19.0
Date: Thu, 12 Sep 2024 14:52:16 +0000
Message-ID: <322432.c2346524663@nixpkgs.nixlore.dev>
In-Reply-To: <322432@nixpkgs.nixlore.dev>
References: <322432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322432#issuecomment-2346524663
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Result of `nixpkgs-review pr 322432` run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)
> 2 packages failed to build:
> 
> 
> ```
> error: builder for '/nix/store/m5i7icj80ffjzd81bz7k8gcry3d6facm-httptoolkit-server-1.19.0.drv' failed with exit code 1;
>        last 25 log lines:
>        >
>        > > httptoolkit-server@1.19.0 build:src:ts
>        > > tsc --build --force
>        >
>        >
>        > > httptoolkit-server@1.19.0 build:release
>        > > npm-run-all build:manifest build:bundle build:pack
>        >
>        >
>        > > httptoolkit-server@1.19.0 build:manifest
>        > > oclif-dev manifest
>        >
>        >     Error Plugin: httptoolkit-server: libcrypto.so.1.1: cannot open shared
>        >     object file: No such file or directory
>        >     Code: ERR_DLOPEN_FAILED
>        > ERROR: "build:manifest" exited with 1.
>        >
>        > ERROR: `npm build` failed
>        >
>        > Here are a few things you can try, depending on the error:
>        > 1. Make sure your build script (build:release) exists
>        >   If there is none, set `dontNpmBuild = true`.
>        > 2. If the error being thrown is something similar to "error:0308010C:digital envelope routines::unsupported", add `NODE_OPTIONS = "--openssl-legacy-provider"` to your derivation
>        >   See https://github.com/webpack/webpack/issues/14532 for more information.
> ```

Hopefully building `node-datachannel` from source fixed this error. Could you test again?
