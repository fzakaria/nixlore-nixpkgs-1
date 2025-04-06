From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_00/14]_u-config:_0.33.1_=E2=86=92_0.34.0?=
Date: Sun, 06 Apr 2025 20:46:45 +0000
Message-ID: <396618.rc2030266668@nixpkgs.nixlore.dev>
In-Reply-To: <396618.rc2030261814@nixpkgs.nixlore.dev>
References: <396618@nixpkgs.nixlore.dev> <396618.rc2030261814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396618#discussion_r2030266668
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/u-/u-config-unwrapped/package.nix b/pkgs/by-name/u-/u-config-unwrapped/package.nix
> @@ -0,0 +1,121 @@
> [...]
> +        "-fno-asynchronous-unwind-tables"
> +        "-static"
> +        "-nostdlib"
> +        "-Wl,--gc-sections"
> +      ]
> +      ++ optionals (stdenv.cc.isGNU) [
> +        # avoid generating calls to memset() and memcpy()
> +        "-fno-tree-loop-distribute-patterns"

The libc‐free versions are not linked to the system libc, but instead perform system calls directly.

They don’t call `memset()` or `memcpy()` themselves, the compiler may however detect memset‐ and memcpy‐like patterns in the code and replace them with calls to those functions.

This is an issue as we are explicitly not linking the system libc with `-nostdlib`.

I have yet to figure out how to avoid that when compiling with Clang / LLVM, but for GCC `-fno-tree-loop-distribute-patterns` should do the trick.
