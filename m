From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpeg: 7.1 -> 7.1.1
Date: Mon, 03 Mar 2025 17:04:41 +0000
Message-ID: <386577.rc1977872131@nixpkgs.nixlore.dev>
In-Reply-To: <386577.rc1977064065@nixpkgs.nixlore.dev>
References: <386577@nixpkgs.nixlore.dev> <386577.rc1977064065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386577#discussion_r1977872131
X-GitHub-Login: jopejoe1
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

Thanks for the explanation, after reading it i would be in favor of following @emilazy's intention on this and maybe adding a comment about it.
