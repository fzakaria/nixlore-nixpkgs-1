From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] treewide: passthru outputBin as `bin`
Date: Sat, 21 Jun 2025 10:23:47 +0000
Message-ID: <418439.c2993507485@nixpkgs.nixlore.dev>
In-Reply-To: <418439@nixpkgs.nixlore.dev>
References: <418439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418439#issuecomment-2993507485
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * Otherwise cross is needlessly complicated, due to the build platform being baked into the derivation outputs (instead of just the host platform, as is natural)

This is an inherent reality of the way Nixpkgs cross works, I think: the assumption is they there is only one build platform, and it is not necessarily erased. `dev` is one step up in the cross stack: it is for consuming on the build platform by build tools. This is obscured by the fact that it usually contains header files that often don't include anything referencing the build platform, and can contain host platform executable code in static libraries (consider though that this code is never executed from that output, but instead consumed by a linker on the build platform). But consider precompiled headers, which are to be consumed by a compiler running on the build platform and IIRC can be build-platform-specific (consider endianness).

The `nativeBuildInputs` approach, other than resulting in double the builds, doesn't work correctly in all cases. For instance, consider Swift macros, which are libraries that link against the compiler, built together with runtime libraries... a library may not support being used at runtime on the build platform and would therefore not be able to be used in `nativeBuildInputs` unless we lifted all Swift libraries to put target platform code in their outputs, which would be no more cross-correct and really worse since `stdenv.targetPlatform` is evil. So I think `$dev/lib` would be precisely the best place for those macro libraries.

Similarly Qt cross expects its headers/libraries and its build tools to come from a common build of Qt with a shared configuration and using tools from the build platform instead keeps breaking `strictDeps`.

In an ideal world things would be different and cross would be fully transparent but that's already not something the current Nixpkgs cross architecture can achieve. I think accepting that the expectation is already for `$dev` to be consumed one platform up and being okay with the fact that that means we'll sometimes have `$dev/{bin,lib}` is the most pragmatic approach, and although it's imperfect I don't think it's incorrect per se. After all, your host platform could be an 8-bit microcontroller that uses EBCDIC and can't host a C compiler. How, then, could the `dev` output be intended to be coherent on that platform, rather than the build one?

OTOH that does mean that `outputBin` is probably not right to set here. But I'd expect e.g. `lib.getExe sdl2-compat.dev` to do the right thing.
