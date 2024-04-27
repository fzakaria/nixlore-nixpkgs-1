From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] missidentify: init at 1.0
Date: Sat, 27 Apr 2024 07:28:50 +0000
Message-ID: <289535.rc1581750315@nixpkgs.nixlore.dev>
In-Reply-To: <289535.patch.265c3d737ebb@nixpkgs.nixlore.dev>
References: <289535@nixpkgs.nixlore.dev> <289535.patch.265c3d737ebb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289535#discussion_r1581750315
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/missidentify/package.nix b/pkgs/by-name/mi/missidentify/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +    })
> +    # fix darwin build
> +    ./fix-darwin-build.patch
> +  ];
> +
> +  nativeBuildInputs = [ autoreconfHook ];
> +
> +  configureFlags = lib.optionals (stdenv.hostPlatform.isAarch32 || stdenv.hostPlatform.isAarch64) [ "--build=arm" ];

Is it intended to work for both?
