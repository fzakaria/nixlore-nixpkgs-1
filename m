From: "HeitorAugustoLN" <HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xdg-desktop-portal-luminous: init at 0.1.8
Date: Sat, 15 Mar 2025 21:42:39 +0000
Message-ID: <389933.rc1997339689@nixpkgs.nixlore.dev>
In-Reply-To: <389933.rc1997328621@nixpkgs.nixlore.dev>
References: <389933@nixpkgs.nixlore.dev> <389933.rc1997328621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389933#discussion_r1997339689
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xd/xdg-desktop-portal-luminous/package.nix b/pkgs/by-name/xd/xdg-desktop-portal-luminous/package.nix
> @@ -0,0 +1,72 @@
> [...]
> +  ];
> +
> +  env.LIBCLANG_PATH = "${lib.getLib libclang}/lib";
> +
> +  configurePhase = ''
> +    runHook preConfigure
> +
> +    meson build --prefix=$out --libdir=$out/lib --libexecdir=$out/libexec --buildtype=release

For some reason, it is not being run in the configure phase. Not sure why
