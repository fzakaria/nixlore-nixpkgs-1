From: "felixsinger" <felixsinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xrock: init at 1.1.2
Date: Wed, 26 Mar 2025 03:43:45 +0000
Message-ID: <393275.rc2013339714@nixpkgs.nixlore.dev>
In-Reply-To: <393275.rc2013329929@nixpkgs.nixlore.dev>
References: <393275@nixpkgs.nixlore.dev> <393275.rc2013329929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393275#discussion_r2013339714
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xr/xrock/package.nix b/pkgs/by-name/xr/xrock/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +  nativeBuildInputs = [ pkg-config ];
> +
> +  buildInputs = [ libusb1 ];
> +
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    cp xrock $out/bin
> +  '';

The build system runs `make install` which puts the binary into `/usr/local/bin`. Unfortunately the Make script does not respect variables like PREFIX. So I'm doing the install step myself. https://github.com/xboot/xrock/blob/master/Makefile#L70
