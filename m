From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] satdump: init at 1.2.2
Date: Tue, 31 Dec 2024 02:05:53 +0000
Message-ID: <369540.rc1899880446@nixpkgs.nixlore.dev>
In-Reply-To: <369540.patch.c1baf807e81d@nixpkgs.nixlore.dev>
References: <369540@nixpkgs.nixlore.dev> <369540.patch.c1baf807e81d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369540#discussion_r1899880446
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sa/satdump/package.nix b/pkgs/by-name/sa/satdump/package.nix
> @@ -0,0 +1,114 @@
> [...]
> +  withSourceBladeRF ? true,
> +  libbladeRF,
> +}:
> +
> +let
> +  nng_shared = (
> +    nng.overrideAttrs (old: {
> +      cmakeFlags = old.cmakeFlags ++ [ "-DBUILD_SHARED_LIBS=ON" ];

Please add this to the original package in a separate commit
