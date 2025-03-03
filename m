From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpeg: 7.1 -> 7.1.1
Date: Mon, 03 Mar 2025 16:39:47 +0000
Message-ID: <386577.rc1977834324@nixpkgs.nixlore.dev>
In-Reply-To: <386577.rc1977064065@nixpkgs.nixlore.dev>
References: <386577@nixpkgs.nixlore.dev> <386577.rc1977064065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386577#discussion_r1977834324
X-GitHub-Login: emilazy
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

FWIW my intention with that conditional was to have only the FFmpeg our Chromium builds actually use expose the private API to minimize the risk of other things using it unnecessarily. But it’s also not a big deal by any means; it’d apply further back as well.
