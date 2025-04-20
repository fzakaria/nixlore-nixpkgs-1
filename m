From: "FraGag" <FraGag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vgmstream: disable CELT support on non-x86_64
Date: Sun, 20 Apr 2025 15:15:34 +0000
Message-ID: <399984.rc2051745935@nixpkgs.nixlore.dev>
In-Reply-To: <399984.patch.2711554868c1@nixpkgs.nixlore.dev>
References: <399984@nixpkgs.nixlore.dev> <399984.patch.2711554868c1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399984#discussion_r2051745935
X-GitHub-Login: FraGag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vg/vgmstream/package.nix b/pkgs/by-name/vg/vgmstream/package.nix
> @@ -80,28 +82,51 @@ stdenv.mkDerivation rec {
> [...]
> +        [
> +          "-DCELT_0061_PATH=${celt-0_6_1-src}"
> +          "-DCELT_0110_PATH=../dependencies/celt-0.11.0"
> +          # libg719_decode omitted because it doesn't have a free software license
> +        ]
> +      else
> +        [ ]
> +    );

This could be simplified by using `lib.optionals`.
