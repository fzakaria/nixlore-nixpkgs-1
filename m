From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] {gfortran{,48,49},gfortran{6..14}}: move to by-name
Date: Mon, 05 Aug 2024 22:11:51 +0000
Message-ID: <332112.c2270007458@nixpkgs.nixlore.dev>
In-Reply-To: <332112@nixpkgs.nixlore.dev>
References: <332112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332112#issuecomment-2270007458
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I discovered today that while this PR is equivalent in terms of rebuilds and content, it's _not_ equivalent in terms of overrides.

With [the old version of the code](https://github.com/philiptaron/nixpkgs/blob/065545485f2118bdad05688912b43d22e9470409/pkgs/top-level/all-packages.nix#L15224-L15230), `gfortran.override` accepts these parameters:

```
bintools
cc
coreutils
expand-response-params
extraBuildCommands
extraPackages
extraTools
fortify-headers
gccForLibs
gnugrep
includeFortifyHeaders
isCcache
isClang
isGNU
lib
libc
libcxx
name
nativeLibc
nativePrefix
nativeTools
nixSupport
noLibc
propagateDoc
runtimeShell
stdenvNoCC
useCcForLibs
zlib
```

With the new version, it only accepts `wrapCC` and `gcc`.

This makes sense, as `pkgs/by-name` implicitly uses `callPackage`:

https://github.com/NixOS/nixpkgs/blob/087f33007fd846309a30cf805bf2cfae55eec442/pkgs/top-level/by-name-overlay.nix#L55

... and the only two names used in the forwarding package are `wrapCC` and `gcc`.

I don't know of a way to make `callPackage` drop the layer of dereference, and I don't think it should. I'm planning on effectively reverting this patch in order to accomplish the campsite cleaning requested.
