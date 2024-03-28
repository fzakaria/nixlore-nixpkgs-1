From: "phip1611" <phip1611@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] limine: init at 7.3.0
Date: Thu, 28 Mar 2024 09:33:02 +0000
Message-ID: <298048.rc1542592248@nixpkgs.nixlore.dev>
In-Reply-To: <298048.rc1539845448@nixpkgs.nixlore.dev>
References: <298048@nixpkgs.nixlore.dev> <298048.rc1539845448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298048#discussion_r1542592248
X-GitHub-Login: phip1611
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/limine/package.nix b/pkgs/by-name/li/limine/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +  configureFlags = [
> +    "TOOLCHAIN_FOR_TARGET=llvm"
> +    "--enable-all"
> +  ];
> +
> +  installFlags = [ "destdir=$out" "manprefix=/share" ];
> +
> +  outputs = [ "out" "doc" "dev" "man" ];

Okay, `installFlags` can be dropped. The Nix magic still work. But we need `outputs` tho to get everything right.
