From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Jax fixes
Date: Tue, 02 Jul 2024 17:05:33 +0000
Message-ID: <323154.rc1662885996@nixpkgs.nixlore.dev>
In-Reply-To: <323154.patch.291f2360b7dd@nixpkgs.nixlore.dev>
References: <323154@nixpkgs.nixlore.dev> <323154.patch.291f2360b7dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323154#discussion_r1662885996
X-GitHub-Login: SomeoneSerge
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

Waiting for another collapse, but hopefully this is not needed anymore
