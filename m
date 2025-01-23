From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.systems: introduce toolchain, cc, and bintools attributes
Date: Thu, 23 Jan 2025 23:57:42 +0000
Message-ID: <365057.rc1927880253@nixpkgs.nixlore.dev>
In-Reply-To: <365057.patch.10ca9eac5035@nixpkgs.nixlore.dev>
References: <365057@nixpkgs.nixlore.dev> <365057.patch.10ca9eac5035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365057#discussion_r1927880253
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

I think we will want a separate `cxxrtlib` (or `cxxabilib`?) here, because e.g. FreeBSD uses `libc++` but `libcxxrt` rather than `libc++abi`. I believe GCC uses `libsupc++` for this, although I don’t know that much about GCC and I’d appreciate input from someone who does. I also don’t know if you can use `libsupc++` with `libc++` or not.

cc @rhelmot; IIRC FreeBSD currently uses `libstdc++` in Nixpkgs but it sounded like there wasn’t a particularly great reason for that, and aligning on the FreeBSD upstream combination of `libc++` with `libcxxrt` seems like the right thing there.

(Also, we should decide if we want to use the official names like `libc++` here or the mangled ones, but that’s just a nit.)
