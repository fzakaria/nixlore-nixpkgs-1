From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] root: 6.34.08 -> 6.36.00
Date: Mon, 26 May 2025 14:51:00 +0000
Message-ID: <390706.rc2107502301@nixpkgs.nixlore.dev>
In-Reply-To: <390706.patch.c805302ee10d@nixpkgs.nixlore.dev>
References: <390706@nixpkgs.nixlore.dev> <390706.patch.c805302ee10d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390706#discussion_r2107502301
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ro/root/package.nix b/pkgs/by-name/ro/root/package.nix
> @@ -118,6 +123,15 @@ stdenv.mkDerivation rec {
> [...]
>  
> +  patches = [
> +    # Backport of https://github.com/root-project/root/commit/8f21acb
> +    # that can be removed once ROOT is updated to 6.38.00
> +    ./CMake-Get-Clang-directory-from-CLANG_INSTALL_PREFIX.patch
> +    # Revert commit https://github.com/root-project/root/commit/6bd0dba
> +    # because it introduces usage of the xcrun executable from xcode:
> +    ./Revert-cmake-macOS-Auto-detect-CMAKE_OSX_SYSROOT.patch

fetchpatch supports `revert = true` option. This one would probably apply cleanly.
