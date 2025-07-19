From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Fix build with gcc-15 for some core software
Date: Sat, 19 Jul 2025 14:39:04 +0000
Message-ID: <421115.rc2217335522@nixpkgs.nixlore.dev>
In-Reply-To: <421115.rc2217233790@nixpkgs.nixlore.dev>
References: <421115@nixpkgs.nixlore.dev> <421115.rc2217233790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421115#discussion_r2217335522
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/bash/5.nix b/pkgs/shells/bash/5.nix
> @@ -133,10 +133,26 @@ lib.warnIf (withDocs != null)
> [...]
> +      #     extern void add_unwind_protect (void)
> +      #
> +      # Given that GNU Bash is committed to support pre-standard compilers, I don't know
> +      # how to produce an upstreamable patch for this situation. For now, just downgrade
> +      # the C standard.
> +      #
> +      #      ~kaction 2025-06-28
> +      ++ [ "LOCAL_CFLAGS=-std=c99" ];

All good, just wanted to make sure this didn't slip :)
