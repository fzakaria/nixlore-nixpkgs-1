From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ucc: CUDA fixups
Date: Wed, 01 Jan 2025 20:09:58 +0000
Message-ID: <369956.rc1900454741@nixpkgs.nixlore.dev>
In-Reply-To: <369956.rc1900428977@nixpkgs.nixlore.dev>
References: <369956@nixpkgs.nixlore.dev> <369956.rc1900428977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369956#discussion_r1900454741
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/uc/ucc/package.nix b/pkgs/by-name/uc/ucc/package.nix
> @@ -33,43 +56,55 @@ stdenv.mkDerivation rec {
> [...]
>    postPatch = ''
> -
>      for comp in $(find src/components -name Makefile.am); do
> -      substituteInPlace $comp \
> -        --replace "/bin/bash" "${stdenv.shell}"
> +      if ! grep -q "/bin/bash" "$comp"; then
> +        continue
> +      fi

Some of the files don’t have `/bin/bash` in them so replacement would fail, so we skip them if they don’t match.
