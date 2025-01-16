From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.systems: introduce toolchain, cc, and bintools attributes
Date: Thu, 16 Jan 2025 21:46:16 +0000
Message-ID: <365057.rc1919268341@nixpkgs.nixlore.dev>
In-Reply-To: <365057.patch.10ca9eac5035@nixpkgs.nixlore.dev>
References: <365057@nixpkgs.nixlore.dev> <365057.patch.10ca9eac5035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365057#discussion_r1919268341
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

Since we don’t have a clear separation between inputs and outputs for system elaboration (something that I agree we should fix in general), and since this should just be shorthand for setting a handful of other values in a platform definition – something that isn’t done very often at all – I think we should just drop `toolchain` here, and specify `cc`, `bintools`, etc. manually. That will ensure that no code is conditioning on `toolchain` and keep things factored out, at the cost of a bit of extra verbosity in the rare case of someone is defining a new platform.
