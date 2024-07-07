From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dssat: init at 4.8.2.12
Date: Sun, 07 Jul 2024 16:48:17 +0000
Message-ID: <315025.rc1667728943@nixpkgs.nixlore.dev>
In-Reply-To: <315025.patch.d1dee481a509@nixpkgs.nixlore.dev>
References: <315025@nixpkgs.nixlore.dev> <315025.patch.d1dee481a509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315025#discussion_r1667728943
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ds/dssat/package.nix b/pkgs/by-name/ds/dssat/package.nix
> @@ -0,0 +1,74 @@
> [...]
> +    dos2unix
> +    gfortran
> +    makeWrapper
> +  ];
> +
> +  buildInputs = lib.optionals stdenv.isLinux [ glibc.static ];
> +
> +  cmakeFlags = [ "-DCMAKE_INSTALL_PREFIX=${placeholder "out"}/shared/dssat/" ];

Is `shared` vs `share` intentional? I think this should be `share`. Same for all other uses of this path below.
