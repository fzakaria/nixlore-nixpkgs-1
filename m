From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pnetcdf: init at 1.14.0
Date: Fri, 07 Mar 2025 04:50:07 +0000
Message-ID: <386926.rc1984443970@nixpkgs.nixlore.dev>
In-Reply-To: <386926.rc1984441620@nixpkgs.nixlore.dev>
References: <386926@nixpkgs.nixlore.dev> <386926.rc1984441620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386926#discussion_r1984443970
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pn/pnetcdf/package.nix b/pkgs/by-name/pn/pnetcdf/package.nix
> @@ -0,0 +1,86 @@
> [...]
> +  postPatch = ''
> +    patchShebangs src/binding/f77/buildiface
> +  '';
> +
> +  configureFlags = [
> +    "--enable-static=${if enableStatic then "yes" else "no"}"
> +    "--enable-shared=${if enableStatic then "no" else "yes"}"
> +  ];

Not sure for static stdenv, for vanilla x86-64_linux machine it will build shared lib only by default
