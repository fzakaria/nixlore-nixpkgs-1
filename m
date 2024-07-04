From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Jax fixes
Date: Thu, 04 Jul 2024 17:47:34 +0000
Message-ID: <323154.rc1665962754@nixpkgs.nixlore.dev>
In-Reply-To: <323154.rc1664373271@nixpkgs.nixlore.dev>
References: <323154@nixpkgs.nixlore.dev> <323154.rc1664373271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323154#discussion_r1665962754
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jaxlib/default.nix b/pkgs/development/python-modules/jaxlib/default.nix
> @@ -68,16 +68,17 @@ let
> [...]
> -    platforms = platforms.unix;
> +
> +    # Make this platforms.unix once Darwin is supported.
> +    # The top-level jaxlib now falls back to jaxlib-bin on unsupported platforms.
>      # aarch64-darwin is broken because of https://github.com/bazelbuild/rules_cc/pull/136
>      # however even with that fix applied, it doesn't work for everyone:
>      # https://github.com/NixOS/nixpkgs/pull/184395#issuecomment-1207287129
> -    # NOTE: We always build with NCCL; if it is unsupported, then our build is broken.

i'm not entirely sure... my read is that `cudaSupport -> using nccl`, and the logic that was added just happened to forget about the CPU-only case.

cc @ConnorBaker who wrote this in https://github.com/NixOS/nixpkgs/commit/9bebd9e72d6b552fcfd3d1e6716eca6563944f42
