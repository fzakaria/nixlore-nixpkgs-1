From: "Mintsuki" <Mintsuki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] limine: init at 7.3.0
Date: Tue, 26 Mar 2024 18:03:03 +0000
Message-ID: <298048.rc1539845448@nixpkgs.nixlore.dev>
In-Reply-To: <298048.patch.9dcf51fae3ea@nixpkgs.nixlore.dev>
References: <298048@nixpkgs.nixlore.dev> <298048.patch.9dcf51fae3ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298048#discussion_r1539845448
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

Are these `installFlags` and `outputs` options really necessary? Judging from looking at other autotools packages, they do not seem to be, and they seem to potentially be in error.
