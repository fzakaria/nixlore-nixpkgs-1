From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] binsider: init at 0.1.0
Date: Mon, 16 Sep 2024 13:57:43 +0000
Message-ID: <341193.rc1761217172@nixpkgs.nixlore.dev>
In-Reply-To: <341193.rc1761108284@nixpkgs.nixlore.dev>
References: <341193@nixpkgs.nixlore.dev> <341193.rc1761108284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341193#discussion_r1761217172
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/binsider/package.nix b/pkgs/by-name/bi/binsider/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +    homepage = "https://github.com/orhun/binsider";
> +    license = with licenses; [
> +      asl20 # or
> +      mit
> +    ];
> +    maintainers = with maintainers; [ samueltardieu ];
> +    mainProgram = "binsider";
> +    broken = stdenv.isDarwin || stdenv.isAarch64;

As far as I have understood it, `meta.platforms` is meant to be metadata about which platforms the software claims to support. If upstream doesn't specify that, we set it to what we suspect it supports. That's why we have platforms like `windows` and all sort of others platforms where nix isn't really a thing. If something doesn't work in nixpkgs, but we think upstream supports it (or it *should've* worked if it hadn't been for some nixism), it's the job for `meta.broken`.

However, I've seen `meta.platforms` being set very haphazardly all over the place. Platform groups like `platforms.unix` and `platforms.all` can be very misleading, as they include platforms like `redox` and `ghcjs`. A big cleanup should probably be done at some point, but for now I mostly ignore it as long as nothing explicitly wrong is specified (e.g. if `platforms.windows` or `platforms.unix` when the software is made specifically to interact with the linux kernel)
