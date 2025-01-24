From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.systems: introduce toolchain, cc, and bintools attributes
Date: Fri, 24 Jan 2025 02:18:35 +0000
Message-ID: <365057.rc1927994524@nixpkgs.nixlore.dev>
In-Reply-To: <365057.patch.10ca9eac5035@nixpkgs.nixlore.dev>
References: <365057@nixpkgs.nixlore.dev> <365057.patch.10ca9eac5035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365057#discussion_r1927994524
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/default.nix b/lib/systems/default.nix
> @@ -112,15 +131,25 @@ let
>          else if final.isNone                  then "newlib"
>          # TODO(@Ericson2314) think more about other operating systems
>          else                                     "native/impure";
> +
> +      unwinderlib =
> +        /**/ if final.useLLVM || final.useArocc || final.useZig then "libunwind"
> +        else if final.isDarwin then "libunwind-system"
> +        else "libgcc_s";

`libgcc_s` is just the shared library form of `libgcc`; maybe this should just be `libgcc`? (Can you mix and match `unwinderlib` and `rtlib`, or are the possible cases actually just `libgcc`, `compiler-rt` + `libunwind`, and `compiler-rt` + system `libunwind`? If the latter, then perhaps we shouldn’t introduce another variable for the unwinder here.)
