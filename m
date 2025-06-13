From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] libx{dmcp,au,cb,11,ext}: refactor and move to pkgs/by-name from xorg namespace
Date: Fri, 13 Jun 2025 17:41:32 +0000
Message-ID: <402103.rc2145661407@nixpkgs.nixlore.dev>
In-Reply-To: <402103.patch.14ab770784fc@nixpkgs.nixlore.dev>
References: <402103@nixpkgs.nixlore.dev> <402103.patch.14ab770784fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402103#discussion_r2145661407
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libxcb/package.nix b/pkgs/by-name/li/libxcb/package.nix
> @@ -0,0 +1,96 @@
> [...]
> +  ];
> +  propagatedBuildInputs = lib.optional stdenv.hostPlatform.isMinGW windows.mingw_w64_pthreads;
> +
> +  # $dev/include/xcb/xcb.h includes pthread.h
> +  configureFlags = [
> +    "--enable-xkb"
> +    "--enable-xinput"
> +  ] ++ lib.optional stdenv.hostPlatform.isStatic "--disable-shared";

You could drop this if you want — stdenv does it automatically.
