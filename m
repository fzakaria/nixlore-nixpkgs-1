From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages.libunwind: add fake libgcc
Date: Thu, 06 Feb 2025 04:29:00 +0000
Message-ID: <330037.rc1944078838@nixpkgs.nixlore.dev>
In-Reply-To: <330037.rc1760688990@nixpkgs.nixlore.dev>
References: <330037@nixpkgs.nixlore.dev> <330037.rc1760688990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330037#discussion_r1944078838
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/rustc-wrapper/rustc-wrapper.sh b/pkgs/build-support/rust/rustc-wrapper/rustc-wrapper.sh
> @@ -26,4 +26,5 @@ if (( "${NIX_DEBUG:-0}" >= 1 )); then
>      printf "  %q\n" "${extraAfter[@]}" >&2
>  fi
>  
> +export NIX_LDFLAGS="@ldflags@ $NIX_LDFLAGS"

Not if nix-build -A tests.rust-hooks still succeeds.
