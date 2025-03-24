From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.systems: introduce toolchain, cc, and bintools attributes
Date: Mon, 24 Mar 2025 00:34:39 +0000
Message-ID: <365057.rc2009317531@nixpkgs.nixlore.dev>
In-Reply-To: <365057.patch.10ca9eac5035@nixpkgs.nixlore.dev>
References: <365057@nixpkgs.nixlore.dev> <365057.patch.10ca9eac5035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365057#discussion_r2009317531
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/default.nix b/lib/systems/default.nix
> @@ -76,6 +77,44 @@ let
> [...]
> +      cxxlib =
> +        /**/ if final.useLLVM || final.useArocc || final.useZig || final.isDarwin then "libcxx"
> +        else "libstdcxx";
> +
> +      unwinderlib =
> +        /**/ if final.useLLVM || final.useArocc || final.useZig then "libunwind"
> +        else if final.isDarwin then "libunwind-system"
> +        else "libgcc_s";

I think this and maybe other things might be wrong for MinGW + threads + etc., but I’m not sure what would be right and it can probably wait until this work actually starts touching bootstrap in a way that will flag it up.
