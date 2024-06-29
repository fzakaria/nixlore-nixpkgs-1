From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Jax fixes
Date: Sat, 29 Jun 2024 00:01:11 +0000
Message-ID: <323154.rc1659418502@nixpkgs.nixlore.dev>
In-Reply-To: <323154.patch.291f2360b7dd@nixpkgs.nixlore.dev>
References: <323154@nixpkgs.nixlore.dev> <323154.patch.291f2360b7dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323154#discussion_r1659418502
X-GitHub-Login: samuela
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
> +    # FIXME: Bazel fetch is not reproducible

Let's link to the tracking issue https://github.com/NixOS/nixpkgs/issues/321920.
