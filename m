From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.uv: 0.2.15 -> 0.2.21
Date: Fri, 05 Jul 2024 14:03:25 +0000
Message-ID: <323108.c2210939064@nixpkgs.nixlore.dev>
In-Reply-To: <323108@nixpkgs.nixlore.dev>
References: <323108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323108#issuecomment-2210939064
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `libgit2` (and by extension `openssl`) are no longer needed per [astral-sh/uv@`261aa2c`](https://github.com/astral-sh/uv/commit/261aa2c70a93e1705f6bcea142c7cf71d7666dfa). No linkage with `openssl` so it needs removal
> 
> ```
> ~ ldd ./result/bin/uv
> 	linux-vdso.so.1 (0x0000ffffbb999000)
> 	libgcc_s.so.1 => /nix/store/fhwb7ciggg1prl74bahcg36r5bhnkza1-gcc-13.3.0-lib/lib/libgcc_s.so.1 (0x0000ffffb9d80000)
> 	libm.so.6 => /nix/store/xkq5l64pzxp6kb2g6dphd17b8l55cjd4-glibc-2.39-52/lib/libm.so.6 (0x0000ffffb9cd0000)
> 	libc.so.6 => /nix/store/xkq5l64pzxp6kb2g6dphd17b8l55cjd4-glibc-2.39-52/lib/libc.so.6 (0x0000ffffb9b10000)
> 	/nix/store/xkq5l64pzxp6kb2g6dphd17b8l55cjd4-glibc-2.39-52/lib/ld-linux-aarch64.so.1 => /nix/store/27fg1mkiymj2b344j80kygsbxfcdl5qi-glibc-2.39-52/lib/ld-linux-aarch64.so.1 (0x0000ffffbb95c000)
> ```

Thanks for this info. Removed in #323861
