From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghostscript: support SOURCE_DATE_EPOCH for reproducible builds
Date: Thu, 05 Dec 2024 22:14:39 +0000
Message-ID: <362173.rc1872229360@nixpkgs.nixlore.dev>
In-Reply-To: <362173.rc1871992439@nixpkgs.nixlore.dev>
References: <362173@nixpkgs.nixlore.dev> <362173.rc1871992439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362173#discussion_r1872229360
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gh/ghostscript/package.nix b/pkgs/by-name/gh/ghostscript/package.nix
> @@ -72,6 +73,12 @@ stdenv.mkDerivation rec {
>    patches = [
>      ./urw-font-files.patch
>      ./doc-no-ref.diff
> +
> +    # Support SOURCE_DATE_EPOCH for reproducible builds
> +    (fetchpatch2 {
> +      url = "https://bugs.ghostscript.com/attachment.cgi?id=19241";

Thanks for the link, I only found https://bugs.debian.org/cgi-bin/bugreport.cgi?att=1;bug=794004;filename=ghostscript.diff.txt;msg=5, but was deterred by it also patching the changelog.
