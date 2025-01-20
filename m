From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] x2t: init at 8.3.2
Date: Mon, 20 Jan 2025 09:50:20 +0000
Message-ID: <338794.rc1922109137@nixpkgs.nixlore.dev>
In-Reply-To: <338794.patch.ea0b776f716a@nixpkgs.nixlore.dev>
References: <338794@nixpkgs.nixlore.dev> <338794.patch.ea0b776f716a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338794#discussion_r1922109137
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/x2/x2t/package.nix b/pkgs/by-name/x2/x2t/package.nix
> @@ -0,0 +1,357 @@
> [...]
> +  icu,
> +  freetype,
> +  qt5,
> +  harfbuzz,
> +  # needs to be static and built with MD2 support!
> +  openssl,
> +  # should find out if newer versions work...
> +  v8,

`v8` has been (rightfully) dropped from nixpkgs since, so we should really see if we can support running with a newer v8. Newer v8's are available via `nodejs.libv8`, but I've already verified it's not a drop-in replacement: some work will be needed to be able to use it. Hopefully not too much :crossed_fingers:
