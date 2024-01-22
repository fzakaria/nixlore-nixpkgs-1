From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] compressFirmwareXz: never compress lib/firmware/edid
Date: Mon, 22 Jan 2024 09:21:53 +0000
Message-ID: <279828.rc1461557810@nixpkgs.nixlore.dev>
In-Reply-To: <279828.rc1446582414@nixpkgs.nixlore.dev>
References: <279828@nixpkgs.nixlore.dev> <279828.rc1446582414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279828#discussion_r1461557810
X-GitHub-Login: flokli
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

But it'd be happy about ' -path 'lib/firmware/edid/*', no?

> I think it'd make more sense for readability to just "constant-propagate" the -path 'lib/firmware/edid/*' into the three occurences, and add a comment in front, stating edids are excluded from compression.

I think that's approach is simpler than these bash arrays. We can revisit once there's more than a single element, but let's keep this simple for now, happy to merge then.
