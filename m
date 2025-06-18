From: "chetgurevitch" <chetgurevitch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/stage-1: always include util-linux mount
Date: Wed, 18 Jun 2025 01:56:46 +0000
Message-ID: <414391.rc2153469960@nixpkgs.nixlore.dev>
In-Reply-To: <414391.rc2147489649@nixpkgs.nixlore.dev>
References: <414391@nixpkgs.nixlore.dev> <414391.rc2147489649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414391#discussion_r2153469960
X-GitHub-Login: chetgurevitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/stage-1.nix b/nixos/modules/system/boot/stage-1.nix
> @@ -225,17 +207,7 @@ let
> [...]
> -              $out/bin/mount.zfs -h 2>&1 | grep -q "Usage: mount.zfs"
> -            ''
> -          else
> -            ''
> -              $out/bin/mount --help 2>&1 | grep -q "BusyBox"
> -            ''
> -        }
> +        $out/bin/mount -V 1>&1 | grep -q "mount from util-linux"

Yeah I think you're right, as written it's just redirecting stdout to uh, stdout. I'll push another commit fixing it.
