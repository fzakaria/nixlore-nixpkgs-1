From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] icestudio: init at unstable-2024-07-11
Date: Fri, 13 Sep 2024 16:00:18 +0000
Message-ID: <326358.rc1759117191@nixpkgs.nixlore.dev>
In-Reply-To: <326358.patch.38cf715c4d96@nixpkgs.nixlore.dev>
References: <326358@nixpkgs.nixlore.dev> <326358.patch.38cf715c4d96@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326358#discussion_r1759117191
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ic/icestudio/package.nix b/pkgs/by-name/ic/icestudio/package.nix
> @@ -0,0 +1,99 @@
> [...]
> +    "--legacy-peer-deps"
> +
> +    # We want to avoid call the scripts/postInstall.sh until we copy the
> +    # collection and app derivation we do that on installPhase
> +    "--ignore-scripts"
> +  ];
> +
> +  buildPhase = ''

When overriding phases directly, you should add the pre/post hooks (see the [docs](https://github.com/NixOS/nixpkgs/blob/master/doc/stdenv/stdenv.chapter.md#phases-sec-stdenv-phases))
