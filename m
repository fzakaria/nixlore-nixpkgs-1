From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.systems: introduce toolchain, cc, and bintools attributes
Date: Mon, 24 Mar 2025 00:23:52 +0000
Message-ID: <365057.rc2009312731@nixpkgs.nixlore.dev>
In-Reply-To: <365057.rc1927880253@nixpkgs.nixlore.dev>
References: <365057@nixpkgs.nixlore.dev> <365057.rc1927880253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365057#discussion_r2009312731
X-GitHub-Login: RossComputerGuy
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

Ok, is there also a way to decouple them easily inside GCC/LLVM/Clang? If there is then I'll add the cxxabi attribute.
