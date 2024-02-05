From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] Plasma 6
Date: Mon, 05 Feb 2024 17:01:28 +0000
Message-ID: <286522.rc1478585973@nixpkgs.nixlore.dev>
In-Reply-To: <286522.patch.ff303455f342@nixpkgs.nixlore.dev>
References: <286522@nixpkgs.nixlore.dev> <286522.patch.ff303455f342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286522#discussion_r1478585973
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libappimage/package.nix b/pkgs/by-name/li/libappimage/package.nix
> @@ -0,0 +1,89 @@
> [...]
> +        hash = "sha256-WIMvXNqC1stgPiBTRpXHWq3edIRnQomtRSW2qO52TRo=";
> +      })
> +    ];
> +
> +    postPatch = ''
> +      substituteInPlace cmake/libappimage.pc.in \
> +        --replace 'libdir=''${prefix}/@CMAKE_INSTALL_LIBDIR@' 'libdir=@CMAKE_INSTALL_FULL_LIBDIR@' \
> +        --replace 'includedir=''${prefix}/@CMAKE_INSTALL_INCLUDEDIR@' 'includedir=@CMAKE_INSTALL_FULL_INCLUDEDIR@'

Would be nice if we could try to upstream this
