From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] exiftool: 12.84 -> 13.00
Date: Wed, 30 Oct 2024 19:07:06 +0000
Message-ID: <352441.rc1823233490@nixpkgs.nixlore.dev>
In-Reply-To: <352441.patch.dbbd103491b2@nixpkgs.nixlore.dev>
References: <352441@nixpkgs.nixlore.dev> <352441.patch.dbbd103491b2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352441#discussion_r1823233490
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/perl-modules/ImageExifTool/default.nix b/pkgs/development/perl-modules/ImageExifTool/default.nix
> @@ -11,15 +11,19 @@
> [...]
> -    hash = "sha256-sfSnx5bS7vI0KIhBOpB5VYzP6g8oi0rR7mUTxxNWEA0=";
> +    hash = "sha256-SJV4jzT4NHZfhr5KWtWjJDP1ctdXFg7Ne2Eur17TfoQ=";
>    };
>  
>    nativeBuildInputs = lib.optional stdenv.hostPlatform.isDarwin shortenPerlShebang;
>  
> +  postPatch = ''
> +    patchShebangs exiftool

Note for reviewers: exiftool shebang has been changed to `/usr/bin/env perl`

https://github.com/exiftool/exiftool/compare/12.84..13.00#diff-472839bdc5e9ec2fb7260a29e39a5fe1fbc9991b793860f184bc4a52b57d0803R1
