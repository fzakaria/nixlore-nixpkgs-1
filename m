From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.systems: introduce toolchain, cc, and bintools attributes
Date: Thu, 16 Jan 2025 21:55:32 +0000
Message-ID: <365057.rc1919286937@nixpkgs.nixlore.dev>
In-Reply-To: <365057.rc1919272113@nixpkgs.nixlore.dev>
References: <365057@nixpkgs.nixlore.dev> <365057.rc1919272113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365057#discussion_r1919286937
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/default.nix b/lib/systems/default.nix
> @@ -91,7 +95,26 @@ let
> [...]
> +      else if final.toolchain == "apple" then
> +        "apple"
> +      else "gnu";
> +
> +      libcxx =
> +        /**/ if final.toolchain == "llvm" then "libcxx"
> +        else if final.toolchain == "gnu" then "libstdcxx"
> +        else null;

> Are `hostPlatform.libcxx == "libcxx"` and `stdenv.cc.libcxx != null` ever going to disagree?

Yes.

```
nix-repl> legacyPackages.aarch64-linux.stdenv.cc.libcxx
null

nix-repl> legacyPackages.aarch64-linux.stdenv.hostPlatform.libcxx
"libstdcxx"
```

`stdenv.cc.libcxx` doesn't look like a reliable way to get the C++ stdlib.

> If we keep it, we should probably give it a name that doesn’t overlap with one of the options, to avoid confusion. There’s also the distinction of `libc++abi` vs. `libcxxrt` even when using `libc++`.

So what would be a better name? `cxx-std`?
