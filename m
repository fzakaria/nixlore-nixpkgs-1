From: "pinpox" <pinpox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dmraid: patch dmevent_tool.c to compile on modern gcc versions (#367926)
Date: Sat, 28 Dec 2024 17:26:19 +0000
Message-ID: <368470.c2564385699@nixpkgs.nixlore.dev>
In-Reply-To: <368470@nixpkgs.nixlore.dev>
References: <368470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368470#issuecomment-2564385699
X-GitHub-Login: pinpox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This fixed the build for me, thanks!
> 
> Here's an overlay for anyone else that wants this fix on the current `nixos-unstable`.
> 
> ```nix
> dmraid = prev.dmraid.overrideAttrs (oA: {
>   patches = oA.patches ++ [
>     (prev.fetchpatch2 {
>       url = "https://raw.githubusercontent.com/NixOS/nixpkgs/f298cd74e67a841289fd0f10ef4ee85cfbbc4133/pkgs/os-specific/linux/dmraid/fix-dmevent_tool.patch";
>       hash = "sha256-MmAzpdM3UNRdOk66CnBxVGgbJTzJK43E8EVBfuCFppc=";
>     })
>   ];
> });
> ```

```
[ahorn:rebuild] error: builder for '/nix/store/9rd3hq27zs1idx2156yiwism6gvx5d2z-dmraid-1.0.0.rc16.drv' failed with exit code 1;
[ahorn:rebuild]        last 15 log lines:
[ahorn:rebuild]        > Running phase: unpackPhase
[ahorn:rebuild]        > unpacking source archive /nix/store/j6ra0kjdjibnavjwk5m5lf616bi23hbc-dmraid-1.0.0.rc16.tar.bz2
[ahorn:rebuild]        > source root is dmraid
[ahorn:rebuild]        > setting SOURCE_DATE_EPOCH to timestamp 1253140355 of file dmraid/1.0.0.rc16/lib/Makefile.in
[ahorn:rebuild]        > Running phase: patchPhase
[ahorn:rebuild]        > applying patch /nix/store/zda1d78g307zc3qwahnwq5fhaxpl3hn0-hardening-format.patch
[ahorn:rebuild]        > patching file 1.0.0.rc16/lib/events/libdmraid-events-isw.c
[ahorn:rebuild]        > applying patch /nix/store/v23z0lj0f00h5by27cf80zr18kr92r3w-fix-dmevent_tool.patch
[ahorn:rebuild]        > patching file 1.0.0.rc16/tools/dmevent_tool.c
[ahorn:rebuild]        > applying patch /nix/store/v23z0lj0f00h5by27cf80zr18kr92r3w-fix-dmevent_tool.patch
[ahorn:rebuild]        > patching file 1.0.0.rc16/tools/dmevent_tool.c
[ahorn:rebuild]        > Reversed (or previously applied) patch detected!  Assume -R? [n]
[ahorn:rebuild]        > Apply anyway? [n]
[ahorn:rebuild]        > Skipping patch.
[ahorn:rebuild]        > 2 out of 2 hunks ignored -- saving rejects to file 1.0.0.rc16/tools/dmevent_tool.c.rej
[ahorn:rebuild]        For full logs, run 'nix log /nix/store/9rd3hq27zs1idx2156yiwism6gvx5d2z-dmraid-1.0.0.rc16.drv'.
[ahorn:rebuild] copying path '/nix/store/x6wh1a1xnyzvh4k0x6ggdr8w9w38zl52-fontconfig-2.15.0-dev' from 'https://cache.nixos.org'...
[ahorn:rebuild] error: 1 dependencies of derivation '/nix/store/a2a2fxnd920fmhlwy4gl1clqz0gr45sh-os-prober-1.83.drv' failed to build
```

The patch failes to apply for me on untsable, did anything change?
