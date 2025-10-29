From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] exiftool: add missing dependencies
Date: Wed, 29 Oct 2025 20:00:52 +0000
Message-ID: <368911.rc2475196313@nixpkgs.nixlore.dev>
In-Reply-To: <368911.rc2304059265@nixpkgs.nixlore.dev>
References: <368911@nixpkgs.nixlore.dev> <368911.rc2304059265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368911#discussion_r2475196313
X-GitHub-Login: anthonyroussel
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

Removed UnicodeLineBreak from propagatedBuildInputs.
Indeed, upstream described it as "not worth recommending -- only for column alignment of some languages"
