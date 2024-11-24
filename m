From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.posix-socket: fix build on darwin
Date: Sun, 24 Nov 2024 19:34:36 +0000
Message-ID: <358753.rc1855519586@nixpkgs.nixlore.dev>
In-Reply-To: <358753.rc1855496775@nixpkgs.nixlore.dev>
References: <358753@nixpkgs.nixlore.dev> <358753.rc1855496775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358753#discussion_r1855519586
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-darwin.nix b/pkgs/development/haskell-modules/configuration-darwin.nix
> @@ -175,6 +175,19 @@ self: super: ({
> [...]
> +  posix-socket = overrideCabal (drv: {
> +    # By default, the wrong uio.h is picked up which doesn't expose the UIO_MAXIOV constant.
> +    # This links the correct internal file that contains this constant
> +    # The upstream version contains code that doesn't compile but is hidden behind compiler
> +    # directives that are always set on Linux but not on darwin. Removing the lines containing
> +    # the invalid code actually makes it compile and work
> +    postPatch = ''
> +      substituteInPlace src/System/Posix/Socket.hsc --replace-fail '#include <sys/uio.h>' '#include "${pkgs.apple-sdk}/Platforms/MacOSX.platform/Developer/SDKs/MacOSX11.3.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/uio.h"'

Yeah this isn’t right for `x86_64-darwin` on 24.11 and it’s not really what you should be doing in general. `"$include <$SDKROOT/System/Library/Frameworks/Kernel.framework/Header/sys/uio.h>"` would be the “correct” hack, but this looks more like we’re holding `hsc2c` wrong. Is there an easy way of seeing what flags we’re ultimately passing to the C compiler? (And also is there an easy way to pass more, preferably with a less blunt instrument than `NIX_CFLAGS_COMPILE`?)
