From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.systems: introduce toolchain, cc, and bintools attributes
Date: Mon, 24 Mar 2025 01:06:30 +0000
Message-ID: <365057.rc2009330642@nixpkgs.nixlore.dev>
In-Reply-To: <365057.rc2009315053@nixpkgs.nixlore.dev>
References: <365057@nixpkgs.nixlore.dev> <365057.rc2009315053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365057#discussion_r2009330642
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/default.nix b/lib/systems/default.nix
> @@ -92,6 +131,8 @@ let
>        isCompatible = _: throw "2022-05-23: isCompatible has been removed in favor of canExecute, refer to the 22.11 changelog for details";
>        # Derived meta-data
>        useLLVM = final.isFreeBSD || final.isOpenBSD;
> +      useArocc = false;
> +      useZig = false;

No because `args` is merged on top, that's how `libc`, `isStatic`, and a bunch of other things work.
