From: "Mintsuki" <Mintsuki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] limine: init at 7.3.0
Date: Thu, 28 Mar 2024 08:31:30 +0000
Message-ID: <298048.rc1542509223@nixpkgs.nixlore.dev>
In-Reply-To: <298048.rc1539845448@nixpkgs.nixlore.dev>
References: <298048@nixpkgs.nixlore.dev> <298048.rc1539845448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298048#discussion_r1542509223
X-GitHub-Login: Mintsuki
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

Alright, okay about the `outputs` line, but what about `installFlags`? Limine's build system never uses `destdir` nor `manprefix` variables... are you sure this is doing anything? The only precedent I can find for this is in the `pkgs/os-specific/linux/mceinject/default.nix` package, but in that case the plain makefile mce-inject uses does use `destdir` and `manprefix`.
