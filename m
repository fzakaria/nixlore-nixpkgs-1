From: "nmouha" <nmouha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpeg: 7.1 -> 7.1.1
Date: Mon, 03 Mar 2025 17:21:53 +0000
Message-ID: <386577.rc1977896423@nixpkgs.nixlore.dev>
In-Reply-To: <386577.rc1977064065@nixpkgs.nixlore.dev>
References: <386577@nixpkgs.nixlore.dev> <386577.rc1977064065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386577#discussion_r1977896423
X-GitHub-Login: nmouha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/ffmpeg/generic.nix b/pkgs/development/libraries/ffmpeg/generic.nix
> @@ -464,9 +464,10 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>        })
>      ]
> -    ++ optionals (lib.versionAtLeast version "7.1") [
> +    ++ optionals (lib.versionAtLeast version "7.1" && lib.versionOlder version "7.1.1") [
>        ./fix-fate-ffmpeg-spec-disposition-7.1.patch
> -
> +    ]
> +    ++ optionals (lib.versionAtLeast version "7.1.1") [

If the intention was that only Chromium builds have the private API, then why not move this patch to the Chromium package? Now, this private API is also present in the many hundreds of other packages that use FFmpeg 7...

I guess the most likely reason is that Arch Linux does it this way as well... But it seems to me that the maintenance burden would be lower (and this conversation would have been avoided) if patches were applied at the level where they are actually needed...

That said, I agree that it's not a big deal.
