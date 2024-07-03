From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Jax fixes
Date: Wed, 03 Jul 2024 15:18:42 +0000
Message-ID: <323154.rc1664373271@nixpkgs.nixlore.dev>
In-Reply-To: <323154.patch.291f2360b7dd@nixpkgs.nixlore.dev>
References: <323154@nixpkgs.nixlore.dev> <323154.patch.291f2360b7dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323154#discussion_r1664373271
X-GitHub-Login: SomeoneSerge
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

> NOTE: We always build with NCCL; if it is unsupported, then our build is broken.

This is a peculiar comment, if the derivation depended on nccl and nccl was unsupported for the platform, the evaluation would fail saying exactly that: nccl is not supported on this platform. It also seems like the cpu-only jaxlib didn't actually have nccl in the inputs. Am I reading this right? CC @samuela
