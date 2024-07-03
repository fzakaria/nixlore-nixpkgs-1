From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Jax fixes
Date: Wed, 03 Jul 2024 11:22:46 +0000
Message-ID: <323154.rc1664031517@nixpkgs.nixlore.dev>
In-Reply-To: <323154.rc1662885996@nixpkgs.nixlore.dev>
References: <323154@nixpkgs.nixlore.dev> <323154.rc1662885996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323154#discussion_r1664031517
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jaxlib/default.nix b/pkgs/development/python-modules/jaxlib/default.nix
> @@ -77,7 +77,9 @@ let
>      # however even with that fix applied, it doesn't work for everyone:
>      # https://github.com/NixOS/nixpkgs/pull/184395#issuecomment-1207287129
>      # NOTE: We always build with NCCL; if it is unsupported, then our build is broken.
> -    broken = effectiveStdenv.isDarwin || nccl.meta.unsupported;
> +
> +    # FIXME: Bazel fetch is not reproducible (see #321920).
> +    broken = true;

Ok, dropped
