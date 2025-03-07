From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pnetcdf: init at 1.14.0
Date: Fri, 07 Mar 2025 04:46:29 +0000
Message-ID: <386926.rc1984441620@nixpkgs.nixlore.dev>
In-Reply-To: <386926.patch.6b8dd0cf7bc3@nixpkgs.nixlore.dev>
References: <386926@nixpkgs.nixlore.dev> <386926.patch.6b8dd0cf7bc3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386926#discussion_r1984441620
X-GitHub-Login: NickCao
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

This should have already been handled by stdenv?
