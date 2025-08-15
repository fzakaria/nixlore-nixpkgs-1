From: "importantblimp" <importantblimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sdrpp: 1.1.0 -> 1.2.1
Date: Fri, 15 Aug 2025 07:09:11 +0000
Message-ID: <420930.rc2278432977@nixpkgs.nixlore.dev>
In-Reply-To: <420930.rc2265577311@nixpkgs.nixlore.dev>
References: <420930@nixpkgs.nixlore.dev> <420930.rc2265577311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420930#discussion_r2278432977
X-GitHub-Login: importantblimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sd/sdrpp/package.nix b/pkgs/by-name/sd/sdrpp/package.nix
> @@ -90,7 +91,7 @@ stdenv.mkDerivation rec {
>        --replace "codec2.h" "codec2/codec2.h"
>      # Since the __TIME_ and __DATE__ is canonicalized in the build,
>      # use our qualified version shown in the programs window title.
> -    substituteInPlace core/src/version.h --replace "1.1.0" "$version"
> +    substituteInPlace core/src/version.h --replace "1.1.0" "$version" # Upstream haven't updated their version number from 1.1.0

Interesting...

When I run `nix-build . -A sdrpp` with `--replace-fail` I get:

```
substituteStream() in derivation sdrpp-1.2.1-unstable-2025-06-25: WARNING: '--replace' is deprecated, use --replace-{fail,warn,quiet}. (file 'CMakeLists.txt')
substituteStream() in derivation sdrpp-1.2.1-unstable-2025-06-25: WARNING: pattern /usr/share doesn't match anything in file 'CMakeLists.txt'
substituteStream() in derivation sdrpp-1.2.1-unstable-2025-06-25: ERROR: pattern 1.2.1 doesn't match anything in file 'core/src/version.h'
error: builder for '/nix/store/vdiv46a233fdj9xyv50fs4npbjmrr2ag-sdrpp-1.2.1-unstable-2025-06-25.drv' failed with exit code 1;
       last 14 log lines:
       > Using udevCheckHook
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/0hah6rsckfrhpzac1d96mjy7d8f6xlm5-source
       > source root is source
       > Running phase: patchPhase
       > applying patch /nix/store/6h9kwc0py2shgnwilywiislm52mfj9si-runtime-prefix.patch
       > patching file core/src/core.cpp
       > Hunk #1 succeeded at 258 with fuzz 2 (offset 16 lines).
       > Hunk #2 succeeded at 334 with fuzz 2 (offset 44 lines).
       > patching file core/src/gui/main_window.cpp
       > Hunk #1 succeeded at 39 with fuzz 1 (offset -5 lines).
       > substituteStream() in derivation sdrpp-1.2.1-unstable-2025-06-25: WARNING: '--replace' is deprecated, use --replace-{fail,warn,quiet}. (file 'CMakeLists.txt')
       > substituteStream() in derivation sdrpp-1.2.1-unstable-2025-06-25: WARNING: pattern /usr/share doesn't match anything in file 'CMakeLists.txt'
       > substituteStream() in derivation sdrpp-1.2.1-unstable-2025-06-25: ERROR: pattern 1.2.1 doesn't match anything in file 'core/src/version.h'
       For full logs, run:
         nix log /nix/store/vdiv46a233fdj9xyv50fs4npbjmrr2ag-sdrpp-1.2.1-unstable-2025-06-25.drv
```

The content of `/nix/store/0hah6rsckfrhpzac1d96mjy7d8f6xlm5-source/core/src/version.h` is

```
#pragma once

#define VERSION_STR "1.1.0"                                                                                                                                                                                                                                                                            
```

Which is different to https://github.com/AlexandreRouma/SDRPlusPlus/blob/a94e2d6712a6e5c80d6f6f27052e38be8a2ae0a9/core/src/version.h as you say.

I have rebased my branch onto master, but my notes indicate this was a problem when I first did the build (hence the comment).

Can you reproduce this on your machine?
And do you have any thoughts on what might be happening here?
