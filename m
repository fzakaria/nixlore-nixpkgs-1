From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] bitwuzla: fix `kissat not compiled in` error
Date: Mon, 21 Apr 2025 12:21:51 +0000
Message-ID: <400299.rc2052326950@nixpkgs.nixlore.dev>
In-Reply-To: <400299.rc2051722161@nixpkgs.nixlore.dev>
References: <400299@nixpkgs.nixlore.dev> <400299.rc2051722161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400299#discussion_r2052326950
X-GitHub-Login: symphorien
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

I had to do it for cadical in https://github.com/NixOS/nixpkgs/pull/301348/files#diff-f6bbe6725501aa719cb30e987d32cd7167a4876bd1368eaf36142e92dc5800f6 if you want an example of how to do it
