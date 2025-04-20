From: "FraGag" <FraGag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vgmstream: disable CELT support on non-x86_64
Date: Sun, 20 Apr 2025 15:14:45 +0000
Message-ID: <399984.rc2051745708@nixpkgs.nixlore.dev>
In-Reply-To: <399984.patch.2711554868c1@nixpkgs.nixlore.dev>
References: <399984@nixpkgs.nixlore.dev> <399984.patch.2711554868c1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399984#discussion_r2051745708
X-GitHub-Login: FraGag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vg/vgmstream/package.nix b/pkgs/by-name/vg/vgmstream/package.nix
> @@ -80,28 +82,51 @@ stdenv.mkDerivation rec {
> [...]
> +          ''
> +            mkdir -p dependencies/celt-0.11.0/
> +            cp -r ${celt-0_11_0-src}/* dependencies/celt-0.11.0/
> +            chmod -R +w dependencies/celt-0.11.0/
> +          ''
> +        else
> +          ""
> +      );

This could be simplified by using `lib.optionalString`.
