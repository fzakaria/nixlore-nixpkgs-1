From: "Mintsuki" <Mintsuki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] limine: init at 7.3.0
Date: Thu, 28 Mar 2024 08:35:53 +0000
Message-ID: <298048.rc1542513821@nixpkgs.nixlore.dev>
In-Reply-To: <298048.patch.9dcf51fae3ea@nixpkgs.nixlore.dev>
References: <298048@nixpkgs.nixlore.dev> <298048.patch.9dcf51fae3ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298048#discussion_r1542513821
X-GitHub-Login: Mintsuki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/limine/package.nix b/pkgs/by-name/li/limine/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +    nasm
> +  ];
> +
> +  configureFlags = [ "--enable-all" ];
> +
> +  enableParallelBuilding = true;
> +  # the bootloader build takes care of the relevant flags by itself
> +  NIX_HARDENING_ENABLE = "";

Is this necessary? You know, you probably don't want to touch hardening flags that affect the normal `limine` executable that runs on the host... The bootloader itself uses `CFLAGS_FOR_TARGET` and `LDFLAGS_FOR_TARGET` and, as you said, it takes care of most flags necessities by itself.
