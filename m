From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.systems: introduce toolchain, cc, and bintools attributes
Date: Mon, 24 Mar 2025 00:22:01 +0000
Message-ID: <365057.rc2009312157@nixpkgs.nixlore.dev>
In-Reply-To: <365057.rc1927880253@nixpkgs.nixlore.dev>
References: <365057@nixpkgs.nixlore.dev> <365057.rc1927880253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365057#discussion_r2009312157
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/default.nix b/lib/systems/default.nix
> @@ -92,6 +96,21 @@ let
> [...]
> +
> +      bintools = if final.useLLVM || final.useArocc || final.useZig || final.isDarwin then
> +        "llvm"
> +      else "gnu";
> +
> +      cxxlib =
> +        /**/ if final.useLLVM || final.useArocc || final.useZig || final.isDarwin then "libcxx"
> +        else "libstdcxx";

No, `libc++` can be used with [`libc++abi`, `libsupc++`, and `libcxxrt`](https://libcxx.llvm.org/VendorDocumentation.html#using-alternate-abi-libraries); all of those libraries implement the Itanium C++ ABI. FreeBSD conventionally uses `libc++` and `libcxxrt`, to my understanding, even though current Nixpkgs practice is weird. So I think we need a separate field here. I do not know about the validity of other combinations – GNU stuff is weird and picky, after all – but we can’t assume that `libc++` implies `libc++abi`.
