From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.systems: introduce toolchain, cc, and bintools attributes
Date: Tue, 21 Jan 2025 13:41:50 +0000
Message-ID: <365057.rc1923751914@nixpkgs.nixlore.dev>
In-Reply-To: <365057.patch.10ca9eac5035@nixpkgs.nixlore.dev>
References: <365057@nixpkgs.nixlore.dev> <365057.patch.10ca9eac5035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365057#discussion_r1923751914
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/default.nix b/lib/systems/default.nix
> @@ -112,15 +131,24 @@ let
>          else if final.isNone                  then "newlib"
>          # TODO(@Ericson2314) think more about other operating systems
>          else                                     "native/impure";
> +
> +      unwinderlib =
> +        /**/ if final.useLLVM || final.useArocc || final.useZig || final.isDarwin then "libunwind"

Should Darwin be a distinct value? It uses the system unwinder, which is based on libunwind, but it’s part of libSystem and linked automatically. If so, I’d make it something like `libunwind-system`. That should also simplify the checks in LLVM for whether to link libunwind.
