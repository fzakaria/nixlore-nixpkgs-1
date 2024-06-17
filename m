From: "rhelmot" <rhelmot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/65] freebsd: various new packages to support a NixBSD system
Date: Mon, 17 Jun 2024 23:14:40 +0000
Message-ID: <320475.rc1643528680@nixpkgs.nixlore.dev>
In-Reply-To: <320475.rc1643461410@nixpkgs.nixlore.dev>
References: <320475@nixpkgs.nixlore.dev> <320475.rc1643461410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320475#discussion_r1643528680
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/bsd/freebsd/pkgs/ping.nix b/pkgs/os-specific/bsd/freebsd/pkgs/ping.nix
> @@ -0,0 +1,24 @@
> [...]
> +  buildInputs = [
> +    libcasper
> +    libcapsicum
> +    libipsec
> +  ];
> +
> +  postPatch = ''
> +    sed -i 's/4555/0555/' $BSDSRCDIR/sbin/ping/Makefile

looks like it's removing a suid bit
