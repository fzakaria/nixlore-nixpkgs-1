From: "Mintsuki" <Mintsuki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] limine: init at 7.3.0
Date: Wed, 27 Mar 2024 23:51:31 +0000
Message-ID: <298048.rc1542160709@nixpkgs.nixlore.dev>
In-Reply-To: <298048.rc1539845448@nixpkgs.nixlore.dev>
References: <298048@nixpkgs.nixlore.dev> <298048.rc1539845448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298048#discussion_r1542160709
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

Hmm okay. But *why* are they necessary over letting Nix do its thing? Is this something that changed compared to some older Nix version? What happens differently if these 2 assignments are omitted?

Pardon my insistence, I am asking because I have checked against several autotools packages already packaged in nixpkgs and they don't have this.
