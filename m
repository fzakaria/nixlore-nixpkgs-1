From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] parabolic: 2024.5.0 -> 2024.11.1
Date: Mon, 09 Dec 2024 23:13:28 +0000
Message-ID: <363469.rc1876893059@nixpkgs.nixlore.dev>
In-Reply-To: <363469.patch.74631977d9e9@nixpkgs.nixlore.dev>
References: <363469@nixpkgs.nixlore.dev> <363469.patch.74631977d9e9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363469#discussion_r1876893059
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libnick/package.nix b/pkgs/by-name/li/libnick/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +  ];
> +
> +  preConfigure = ''
> +    sed -e 's|''${exec_prefix}/@CMAKE_INSTALL_LIBDIR@|@CMAKE_INSTALL_FULL_LIBDIR@|g' \
> +    -e 's|''${prefix}/@CMAKE_INSTALL_INCLUDEDIR@|@CMAKE_INSTALL_FULL_INCLUDEDIR@|g' \
> +    -i cmake/libnick.pc.in
> +  '';
> +

```suggestion

  passthru = {
    tests.pkg-config = testers.hasPkgConfigModules { package = finalAttrs.finalPackage; };
  };

```
