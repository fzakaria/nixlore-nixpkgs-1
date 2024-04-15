From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nemu: init at 3.3.1
Date: Mon, 15 Apr 2024 06:13:25 +0000
Message-ID: <302407.rc1565225410@nixpkgs.nixlore.dev>
In-Reply-To: <302407.patch.5005f0f0b29c@nixpkgs.nixlore.dev>
References: <302407@nixpkgs.nixlore.dev> <302407.patch.5005f0f0b29c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302407#discussion_r1565225410
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/nemu/package.nix b/pkgs/by-name/ne/nemu/package.nix
> @@ -0,0 +1,106 @@
> [...]
> +      --replace-fail /usr/bin/picocom ${picocom}/bin/picocom \
> +      --replace-fail start-stop-daemon ${busybox}/bin/start-stop-daemon
> +
> +    substituteInPlace sh/setup_nemu_nonroot.sh \
> +      --replace-fail /usr/bin/nemu $out/bin/nemu
> +
> +    wrapProgram sh/upgrade_db.sh \
> +      --prefix PATH : "${sqlite}/bin"

Post patch is to early to do this, I think it needs to happen after install. Currently this produces

```
$ cat ./results/nemu/share/nemu/scripts/upgrade_db.sh
#! /nix/store/a1s263pmsci9zykm5xcdf7x9rv26w6d5-bash-5.2p26/bin/bash -e
PATH=${PATH:+':'$PATH':'}
PATH=${PATH/':''/nix/store/dimaw72vq8i9pyyls4h5hha1b41xgzzh-sqlite-3.45.2-bin/bin'':'/':'}
PATH='/nix/store/dimaw72vq8i9pyyls4h5hha1b41xgzzh-sqlite-3.45.2-bin/bin'$PATH
PATH=${PATH#':'}
PATH=${PATH%':'}
export PATH
exec -a "$0" "sh/.upgrade_db.sh-wrapped"  "$@"
```
Notice that `sh/.upgrade_db.sh-wrapped` is not part of the derivation.

Try to move it to `postInstall` or `postFixup` (both seem to be usually used in nixpkgs, not sure what the idiomatic solution is).
