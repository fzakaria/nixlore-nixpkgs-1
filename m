From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.systems: introduce toolchain, cc, and bintools attributes
Date: Sun, 29 Jun 2025 20:15:33 +0000
Message-ID: <365057.rc2173901993@nixpkgs.nixlore.dev>
In-Reply-To: <365057.patch.10ca9eac5035@nixpkgs.nixlore.dev>
References: <365057@nixpkgs.nixlore.dev> <365057.patch.10ca9eac5035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365057#discussion_r2173901993
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/default.nix b/lib/systems/default.nix
> @@ -83,6 +83,48 @@ let
> [...]
> +
> +        cxxrtlib =
> +          if final.useLLVM || final.useArocc || final.useZig || final.isDarwin then
> +            "libcxxabi"
> +          else if final.isLinux then
> +            "libsupc++"
> +          else
> +            "libcxxrt";

We don’t use `libcxxrt` on any platform right now (but in the future it will probably make sense to use `libc++` and `libcxxrt` on FreeBSD rather than the current `libstdc++` plus `libsupc++` stack). This should always be `libsupc++` when using `libstdc++`.

Also, we should be consistent around `cxx` vs. `c++` if we diverge from project names. I think I would favour using the upstream project names (so `libstdc++`, `libc++abi`, `libcxxrt`).
