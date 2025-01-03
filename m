From: "Arjun31415" <Arjun31415@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] epson-escpr: 1.7.20 -> 1.8.6
Date: Fri, 03 Jan 2025 03:02:33 +0000
Message-ID: <369304.rc1901434716@nixpkgs.nixlore.dev>
In-Reply-To: <369304.rc1901366995@nixpkgs.nixlore.dev>
References: <369304@nixpkgs.nixlore.dev> <369304.rc1901366995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369304#discussion_r1901434716
X-GitHub-Login: Arjun31415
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

The issue is that the [warnings patch](https://gitweb.gentoo.org/repo/gentoo.git/tree/net-print/epson-inkjet-printer-escpr/files/1.8.6-warnings.patch) patches files in /lib with CRLF and files in /src with LF in a single patch file. 
So I have to do unix2dos on only a part of the file, which I do not know how to do with nix
