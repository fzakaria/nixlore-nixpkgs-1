From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghostscript: support SOURCE_DATE_EPOCH for reproducible builds
Date: Thu, 05 Dec 2024 19:53:43 +0000
Message-ID: <362173.rc1871992439@nixpkgs.nixlore.dev>
In-Reply-To: <362173.patch.db216f91c299@nixpkgs.nixlore.dev>
References: <362173@nixpkgs.nixlore.dev> <362173.patch.db216f91c299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362173#discussion_r1871992439
X-GitHub-Login: philiptaron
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

I like getting the patch from Debian (the authors) better:

https://salsa.debian.org/debian/ghostscript/-/blob/debian/latest/debian/patches/2010_add_build_timestamp_setting.patch?ref_type=heads

I'm quite amenable to taking most of Debian's patches, as they all look sane from a quick scan.
