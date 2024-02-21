From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gdal: Test LERC support
Date: Wed, 21 Feb 2024 22:16:33 +0000
Message-ID: <290292.rc1498380276@nixpkgs.nixlore.dev>
In-Reply-To: <290292.rc1496862539@nixpkgs.nixlore.dev>
References: <290292@nixpkgs.nixlore.dev> <290292.rc1496862539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290292#discussion_r1498380276
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gdal/default.nix b/pkgs/development/libraries/gdal/default.nix
> @@ -166,7 +169,7 @@ stdenv.mkDerivation (finalAttrs: {
>        giflib
>        libjpeg
>        json_c
> -      lerc
> +      lerc # TODO: Remove?

Please ignore the TODO items for now. This was a note to self to try building *with* the tests and *without* this line, and see if the tests still pass. If they do, that means LERC support has been built in regardless of this line, and we don't need it. If they fail, that means this line is still needed after adding all the cmake flags, and I'll just remove the comment.
