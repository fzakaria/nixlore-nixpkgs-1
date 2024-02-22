From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] 7zz: add setup hook script to unpack DMG files
Date: Thu, 22 Feb 2024 20:30:55 +0000
Message-ID: <289900.rc1499901161@nixpkgs.nixlore.dev>
In-Reply-To: <289900@nixpkgs.nixlore.dev>
References: <289900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289900#discussion_r1499901161
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/archivers/undmg/setup-hook.sh b/pkgs/tools/archivers/undmg/setup-hook.sh
> @@ -1,5 +1,25 @@
>  unpackCmdHooks+=(_tryUnpackDmg)
>  _tryUnpackDmg() {
>      if ! [[ "$curSrc" =~ \.dmg$ ]]; then return 1; fi
> -    undmg "$curSrc"
> +    dmgFs="$(/usr/bin/hdiutil imageinfo "$curSrc" | sed -n '/Name: disk image/s/.*(Apple_\([^ ]*FS\).*)/\1/p')"

We should have a fallback to the old behavior if the program can't be run or fails.
