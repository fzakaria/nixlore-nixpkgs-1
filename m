From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/stage-1: always include util-linux mount
Date: Fri, 06 Jun 2025 07:46:55 +0000
Message-ID: <414391.rc2131693280@nixpkgs.nixlore.dev>
In-Reply-To: <414391.rc2131690588@nixpkgs.nixlore.dev>
References: <414391@nixpkgs.nixlore.dev> <414391.rc2131690588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414391#discussion_r2131693280
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/stage-1.nix b/nixos/modules/system/boot/stage-1.nix
> @@ -226,16 +235,18 @@ let
> [...]
> -              $out/bin/mount.zfs -h 2>&1 | grep -q "Usage: mount.zfs"
>              ''
>            else
>              ''
>                $out/bin/mount --help 2>&1 | grep -q "BusyBox"
>              ''
>          }
> +        ${optionalString zfsRequiresMountHelper ''

we also do this for multipath...
