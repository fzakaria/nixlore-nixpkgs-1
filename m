From: "nazarewk" <nazarewk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] compressFirmwareXz: never compress lib/firmware/edid
Date: Wed, 10 Jan 2024 10:20:42 +0000
Message-ID: <279828.rc1447169206@nixpkgs.nixlore.dev>
In-Reply-To: <279828.rc1446582414@nixpkgs.nixlore.dev>
References: <279828@nixpkgs.nixlore.dev> <279828.rc1446582414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279828#discussion_r1447169206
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

> But you leave the globbing up to `find`, no? So there's no spaces in paths.

This is not really globbing, just a prefix, `find` was not happy about just `-path lib/firmware/edid`
