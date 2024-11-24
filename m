From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.posix-socket: fix build on darwin
Date: Sun, 24 Nov 2024 17:19:16 +0000
Message-ID: <358753.rc1855496775@nixpkgs.nixlore.dev>
In-Reply-To: <358753.patch.5d1dedb96f61@nixpkgs.nixlore.dev>
References: <358753@nixpkgs.nixlore.dev> <358753.patch.5d1dedb96f61@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358753#discussion_r1855496775
X-GitHub-Login: sternenseemann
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

seems like just the sdk needs to be upgraded? This way of fixing it seems problematic since the sdk versions aren't the same on all darwin platforms so the path wouldn't necessarily exist.

cc @NixOS/darwin-maintainers
