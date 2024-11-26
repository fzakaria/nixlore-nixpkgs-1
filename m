From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zip: fix build with GCC 14
Date: Tue, 26 Nov 2024 17:22:04 +0000
Message-ID: <359020.rc1858956338@nixpkgs.nixlore.dev>
In-Reply-To: <359020.patch.584da3b7cef1@nixpkgs.nixlore.dev>
References: <359020@nixpkgs.nixlore.dev> <359020.patch.584da3b7cef1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359020#discussion_r1858956338
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zi/zip/package.nix b/pkgs/by-name/zi/zip/package.nix
> @@ -27,17 +27,45 @@ stdenv.mkDerivation rec {
> [...]
>    patches = [
> -    # Trying to use `memset` without declaring it is flagged as an error with clang 16, causing
> -    # the `configure` script to incorrectly define `ZMEM`. That causes the build to fail due to
> -    # incompatible redeclarations of `memset`, `memcpy`, and `memcmp` in `zip.h`.
> -    ./fix-memset-detection.patch
>      # Implicit declaration of `closedir` and `opendir` cause dirent detection to fail with clang 16.
>      ./fix-implicit-declarations.patch
> -    # Buffer overflow on Unicode characters in path names

This patch was moved below as part of the Gentoo patches.
