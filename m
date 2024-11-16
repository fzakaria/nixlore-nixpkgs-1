From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] runInLinuxVM: fix for structured attrs
Date: Sat, 16 Nov 2024 16:35:20 +0000
Message-ID: <354535.rc1845059202@nixpkgs.nixlore.dev>
In-Reply-To: <354535.patch.97ed6b4565e7@nixpkgs.nixlore.dev>
References: <354535@nixpkgs.nixlore.dev> <354535.patch.97ed6b4565e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354535#discussion_r1845059202
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/vm/default.nix b/pkgs/build-support/vm/default.nix
> @@ -169,7 +169,11 @@ rec {
> [...]
>    stage2Init = writeScript "vm-run-stage2" ''
>      #! ${bash}/bin/sh
> -    source /tmp/xchg/saved-env
> +    source /build/xchg/saved-env
> +    if [ -f "''${NIX_ATTRS_SH_FILE-}" ]; then
> +      source "$NIX_ATTRS_SH_FILE"
> +    fi
> +    source $stdenv/setup

Can't comment on unchanged lines...

... there is a `out="$1"` line further down below. I think this is redundant, possibly even wrong, with the addition above.

Could also just be unused overall...
