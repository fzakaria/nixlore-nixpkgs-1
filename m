From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Proftpd: init
Date: Tue, 11 Feb 2025 14:21:38 +0000
Message-ID: <379111.rc1950944317@nixpkgs.nixlore.dev>
In-Reply-To: <379111.patch.8a7be1eebc03@nixpkgs.nixlore.dev>
References: <379111@nixpkgs.nixlore.dev> <379111.patch.8a7be1eebc03@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379111#discussion_r1950944317
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/proftpd/package.nix b/pkgs/by-name/pr/proftpd/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +    zlib
> +    libxcrypt-legacy
> +  ];
> +
> +  patches = [ ./proftpd.patch ];
> +
> +  preConfigure = ''
> +    #sed -i s#/usr/include/linux#${glibc}/include/linux# lib/libcap/Makefile

I assume this is dead code and can be removed?
Otherwise, please use `substituteInPlace` with `--replace-fail`, then we'd notice on an upgrade that the replacement needs an update.
