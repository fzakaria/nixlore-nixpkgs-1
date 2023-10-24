From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [Backport release-23.05] imagemagick: 7.1.1-19 -> 7.1.1-20
Date: Tue, 24 Oct 2023 11:38:56 +0000
Message-ID: <263099.rc1370020990@nixpkgs.nixlore.dev>
In-Reply-To: <263099.patch.80945f66c2fa@nixpkgs.nixlore.dev>
References: <263099@nixpkgs.nixlore.dev> <263099.patch.80945f66c2fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263099#discussion_r1370020990
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
> @@ -19616,6 +19616,7 @@ with self; {
>      meta = {
>        description = "Objected-oriented Perl interface to ImageMagick. Use it to read, manipulate, or write an image or image sequence from within a Perl script";
>        license = with lib.licenses; [ imagemagick ];
> +      broken = true; # tests fail


Don't think we should disable perlPackages.ImageMagick, particularly not in a stable release. 

Ref: https://github.com/NixOS/nixpkgs/pull/260245#issuecomment-1777028726
