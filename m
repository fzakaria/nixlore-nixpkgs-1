From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] exiftool: add missing dependencies
Date: Wed, 27 Aug 2025 14:10:12 +0000
Message-ID: <368911.rc2304059265@nixpkgs.nixlore.dev>
In-Reply-To: <368911.patch.ab0038400600@nixpkgs.nixlore.dev>
References: <368911@nixpkgs.nixlore.dev> <368911.patch.ab0038400600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368911#discussion_r2304059265
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/perl-modules/ImageExifTool/default.nix b/pkgs/development/perl-modules/ImageExifTool/default.nix
> @@ -1,29 +1,44 @@
> [...]
> +  nativeBuildInputs = lib.optional stdenv.hostPlatform.isDarwin shortenPerlShebang;
> +
> +  propagatedBuildInputs = [
> +    ArchiveZip
> +    CompressRawLzma
> +    IOCompress
> +    IOCompressBrotli
> +    UnicodeLineBreak

Not sure how to handle those deps but they are from https://github.com/exiftool/exiftool/blob/master/Makefile.PL#L14-L28
