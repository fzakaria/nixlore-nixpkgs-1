From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ucc: CUDA fixups
Date: Wed, 01 Jan 2025 16:36:08 +0000
Message-ID: <369956.rc1900428977@nixpkgs.nixlore.dev>
In-Reply-To: <369956.patch.7844184e59cc@nixpkgs.nixlore.dev>
References: <369956@nixpkgs.nixlore.dev> <369956.patch.7844184e59cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369956#discussion_r1900428977
X-GitHub-Login: SomeoneSerge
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

Isn't this always false? I don't think /bin/bash ever exists in the sandbox (except when there's no sandbox)
