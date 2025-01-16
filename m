From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.systems: introduce toolchain, cc, and bintools attributes
Date: Thu, 16 Jan 2025 22:33:34 +0000
Message-ID: <365057.rc1919324585@nixpkgs.nixlore.dev>
In-Reply-To: <365057.rc1919268341@nixpkgs.nixlore.dev>
References: <365057@nixpkgs.nixlore.dev> <365057.rc1919268341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365057#discussion_r1919324585
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/default.nix b/lib/systems/default.nix
> @@ -91,7 +95,26 @@ let
> [...]
>        isCompatible = _: throw "2022-05-23: isCompatible has been removed in favor of canExecute, refer to the 22.11 changelog for details";
>        # Derived meta-data
> -      useLLVM = final.isFreeBSD || final.isOpenBSD;
> +
> +      toolchain =
> +        /**/ if final.isDarwin then "apple"
> +        else if final.isFreeBSD || final.isOpenBSD then "llvm"
> +        else "gnu";

But I agree with https://github.com/NixOS/nixpkgs/pull/365057#issuecomment-2563752131 that there is no such thing as “the entire toolchain”. The only way factoring out the components of what we currently gloss as *a GCC toolchain* or *an LLVM toolchain* or *an Apple toolchain* leads to a more consistent and flexible system is if we actually tease out the axes of difference. For instance, there is not really an “Apple” toolchain (at least not in Nixpkgs); Darwin uses a mostly LLVM toolchain with a few Apple components. You could want to build for Darwin using LLD (though that currently doesn’t work so well). You could want to build for Linux with Clang, libstdc++, and GNU binutils. Or for Linux with Clang, libc++, and mold.

So my answer to

> There's still cases where we cannot just check the C++ stdlib, CC, or the bintools.

is that we have to enumerate those cases, figure out what the conditionals actually care about, and make sure those are represented orthogonally in the systems. If the fields are not orthogonal – if there’s a reason some of them must be tightly coupled – then we don’t gain anything by allowing them to vary independently.
