From: "pcboy" <pcboy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dssat: init at 4.8.2.12
Date: Mon, 08 Jul 2024 04:36:24 +0000
Message-ID: <315025.rc1667979754@nixpkgs.nixlore.dev>
In-Reply-To: <315025.rc1667728943@nixpkgs.nixlore.dev>
References: <315025@nixpkgs.nixlore.dev> <315025.rc1667728943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315025#discussion_r1667979754
X-GitHub-Login: pcboy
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

@paparodeo originally mentioned `shared` which is why I put the data there. But likely a typo as indeed I see people using `share` instead, which makes sense.

I made the changes. Thank you.
