From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] epson-escpr: 1.7.20 -> 1.8.6
Date: Fri, 03 Jan 2025 03:22:52 +0000
Message-ID: <369304.rc1901440120@nixpkgs.nixlore.dev>
In-Reply-To: <369304.rc1901366995@nixpkgs.nixlore.dev>
References: <369304@nixpkgs.nixlore.dev> <369304.rc1901366995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369304#discussion_r1901440120
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ep/epson-escpr/package.nix b/pkgs/by-name/ep/epson-escpr/package.nix
> @@ -12,15 +19,27 @@ in stdenv.mkDerivation {
> [...]
> -  patches = [ ./cups-filter-ppd-dirs.patch ];
> +  patches = [
> +    ./cups-filter-ppd-dirs.patch
> +    # DOS Line Endings in /lib directory and UNIX Line endings in /src directory.
> +    # So a separate patch for /lib and /src
> +    ./1.8.6-warnings-lib.patch
> +    ./1.8.6-warnings-src.patch
> +    ./1.8-missing-include.patch

I won't block this further, but it might be a good idea to do the same in a `postUnpack` hook.
