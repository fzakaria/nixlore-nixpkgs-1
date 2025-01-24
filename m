From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.systems: introduce toolchain, cc, and bintools attributes
Date: Fri, 24 Jan 2025 00:16:55 +0000
Message-ID: <365057.rc1927913621@nixpkgs.nixlore.dev>
In-Reply-To: <365057.r2571279521@nixpkgs.nixlore.dev>
References: <365057@nixpkgs.nixlore.dev> <365057.r2571279521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365057#discussion_r1927913621
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/so/sourceHighlight/package.nix b/pkgs/by-name/so/sourceHighlight/package.nix
> @@ -92,7 +92,7 @@ stdenv.mkDerivation rec {
>      maintainers = with maintainers; [ SuperSandro2000 ];
>    };
>  }
> -// lib.optionalAttrs (stdenv.targetPlatform.useLLVM or false) {
> +// lib.optionalAttrs (stdenv.hostPlatform.rtlib == "libunwind" && !stdenv.hostPlatform.isDarwin) {
>    # Force linking to "libgcc" so tests pass
>    NIX_CFLAGS_COMPILE = "-lgcc";
>  }

`rtlib == "libunwind"` seems definitely wrong; I suppose this should be `"compiler-rt"`? (I wonder if we should instead make these be attrsets with `.isLibunwind` etc. to catch these cases better…)

Also this just seems very weird in general. Darwin uses `compiler-rt` yet it builds fine without this. Is this really still required? What errors happen without it?
