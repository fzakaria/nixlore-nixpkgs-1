From: "nazarewk" <nazarewk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] compressFirmwareXz: never compress lib/firmware/edid
Date: Tue, 09 Jan 2024 21:49:25 +0000
Message-ID: <279828.rc1446651980@nixpkgs.nixlore.dev>
In-Reply-To: <279828.rc1446582414@nixpkgs.nixlore.dev>
References: <279828@nixpkgs.nixlore.dev> <279828.rc1446582414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279828#discussion_r1446651980
X-GitHub-Login: nazarewk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/kernel/compress-firmware-xz.nix b/pkgs/build-support/kernel/compress-firmware-xz.nix
> @@ -7,14 +7,18 @@ let
> [...]
>  runCommand "${firmware.name}-xz" args ''
> +  edids=(-path 'lib/firmware/edid/*')
>    mkdir -p $out/lib
>    (cd ${firmware} && find lib/firmware -type d -print0) |
> -      (cd $out && xargs -0 mkdir -v --)
> -  (cd ${firmware} && find lib/firmware -type f -print0) |
> +      (cd $out && xargs -0 mkdir -pv --)
> +  (cd ${firmware} && find lib/firmware -type f -not "''${edids[@]}" -print0) |

It's just my preference to use array whenever there is more than 1 argument and running inside bash.

There is no chance to misuse array as opposed to expanding multi-argument variable.

I just hate debugging those sloppy "space in filename" expansions without arrays.
