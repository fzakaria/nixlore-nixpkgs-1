From: "Arjun31415" <Arjun31415@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] epson-escpr: 1.7.20 -> 1.8.6
Date: Fri, 03 Jan 2025 03:12:04 +0000
Message-ID: <369304.rc1901437316@nixpkgs.nixlore.dev>
In-Reply-To: <369304.rc1901366995@nixpkgs.nixlore.dev>
References: <369304@nixpkgs.nixlore.dev> <369304.rc1901366995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369304#discussion_r1901437316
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

No, gentoo is using dos2unix 
https://gitweb.gentoo.org/repo/gentoo.git/tree/net-print/epson-inkjet-printer-escpr/epson-inkjet-printer-escpr-1.8.6.ebuild#n31. 

Edit: They are converting the entire source tarball to unix style endings
