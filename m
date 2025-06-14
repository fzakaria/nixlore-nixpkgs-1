From: "quantenzitrone" <quantenzitrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] libx{dmcp,au,cb,11,ext}: refactor and move to pkgs/by-name from xorg namespace
Date: Sat, 14 Jun 2025 03:02:09 +0000
Message-ID: <402103.rc2146394007@nixpkgs.nixlore.dev>
In-Reply-To: <402103.rc2145661407@nixpkgs.nixlore.dev>
References: <402103@nixpkgs.nixlore.dev> <402103.rc2145661407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402103#discussion_r2146394007
X-GitHub-Login: quantenzitrone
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

i also found out that the other 2 configureFlags do nothing
