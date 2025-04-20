From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] bitwuzla: fix `kissat not compiled in` error
Date: Sun, 20 Apr 2025 13:13:24 +0000
Message-ID: <400299.rc2051722161@nixpkgs.nixlore.dev>
In-Reply-To: <400299.patch.fbede79b9a6b@nixpkgs.nixlore.dev>
References: <400299@nixpkgs.nixlore.dev> <400299.patch.fbede79b9a6b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400299#discussion_r2051722161
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/bitwuzla/package.nix b/pkgs/by-name/bi/bitwuzla/package.nix
> @@ -12,11 +12,40 @@
> [...]
> +  kissat,
>    zlib,
>    pkg-config,
>    cmake,
>  }:
>  
> +let
> +  kissatPkgConfig = stdenv.mkDerivation {

Just put this in kissat derivation?
