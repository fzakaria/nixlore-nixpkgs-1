From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qbe: patch /tmp to ${TMPDIR:-/tmp} on tests and enable parallel building
Date: Mon, 04 Mar 2024 17:37:20 +0000
Message-ID: <292660.rc1511532455@nixpkgs.nixlore.dev>
In-Reply-To: <292660.patch.1d5d897eb9ee@nixpkgs.nixlore.dev>
References: <292660@nixpkgs.nixlore.dev> <292660.patch.1d5d897eb9ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292660#discussion_r1511532455
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/qbe/default.nix b/pkgs/development/compilers/qbe/default.nix
> @@ -16,6 +16,13 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    doCheck = true;
>  
> +  enableParallelBuilding = true;
> +
> +  patches = [
> +    # Use "${TMPDIR:-/tmp}" instead of the latter directly.

Could you add a link to the upstream issue/thread about this?
