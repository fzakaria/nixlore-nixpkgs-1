From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.systems: introduce toolchain, cc, and bintools attributes
Date: Thu, 16 Jan 2025 22:00:06 +0000
Message-ID: <365057.rc1919293972@nixpkgs.nixlore.dev>
In-Reply-To: <365057.rc1919268341@nixpkgs.nixlore.dev>
References: <365057@nixpkgs.nixlore.dev> <365057.rc1919268341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365057#discussion_r1919293972
X-GitHub-Login: RossComputerGuy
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

The problem I have with dropping `toolchain` is then there's no easy way to get what the entire toolchain is. There's still cases where we cannot just check the C++ stdlib, CC, or the bintools.
