From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Jax fixes
Date: Wed, 03 Jul 2024 15:17:11 +0000
Message-ID: <323154.rc1664371140@nixpkgs.nixlore.dev>
In-Reply-To: <323154.patch.291f2360b7dd@nixpkgs.nixlore.dev>
References: <323154@nixpkgs.nixlore.dev> <323154.patch.291f2360b7dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323154#discussion_r1664371140
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jaxlib/default.nix b/pkgs/development/python-modules/jaxlib/default.nix
> @@ -68,16 +68,17 @@ let
> [...]
> +    # Make this platforms.unix once Darwin is supported.
> +    # The top-level jaxlib now falls back to jaxlib-bin on unsupported platforms.
>      # aarch64-darwin is broken because of https://github.com/bazelbuild/rules_cc/pull/136
>      # however even with that fix applied, it doesn't work for everyone:
>      # https://github.com/NixOS/nixpkgs/pull/184395#issuecomment-1207287129
> -    # NOTE: We always build with NCCL; if it is unsupported, then our build is broken.
> -    broken = effectiveStdenv.isDarwin || nccl.meta.unsupported;
> +    platforms = platforms.linux;

This is to make the new `meta.unsupported` logic work. Honestly, I fail to predict what's this going to look like on search.nixos.org now
