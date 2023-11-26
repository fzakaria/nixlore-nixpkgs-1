From: "MakiseKurisu" <MakiseKurisu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] mmdebstrap: init at 1.4.0
Date: Sun, 26 Nov 2023 16:26:12 +0000
Message-ID: <270095.rc1405429609@nixpkgs.nixlore.dev>
In-Reply-To: <270095.rc1405402711@nixpkgs.nixlore.dev>
References: <270095@nixpkgs.nixlore.dev> <270095.rc1405402711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270095#discussion_r1405429609
X-GitHub-Login: MakiseKurisu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/debian-archive-keyring/package.nix b/pkgs/by-name/de/debian-archive-keyring/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +
> +  nativeBuildInputs = [
> +    gnupg
> +    jetring
> +  ];
> +
> +  makeFlags = [
> +    "DESTDIR=${placeholder "out"}"

This one does not seem to support `PREFIX`: https://salsa.debian.org/release-team/debian-archive-keyring/-/blob/2023.4/Makefile#L66-71
