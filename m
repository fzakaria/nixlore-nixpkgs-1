From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zfs: Fix samba freeform settings and 2.1 build
Date: Fri, 06 Sep 2024 19:46:22 +0000
Message-ID: <340165.rc1747638383@nixpkgs.nixlore.dev>
In-Reply-To: <340165.patch.cf572e0f3192@nixpkgs.nixlore.dev>
References: <340165@nixpkgs.nixlore.dev> <340165.patch.cf572e0f3192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340165#discussion_r1747638383
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/zfs/generic.nix b/pkgs/os-specific/linux/zfs/generic.nix
> @@ -182,10 +182,11 @@ let
> [...]
> -      install -v -m444 -D -t $out/share/bash-completion/completions contrib/bash_completion.d/zfs
> -    '' + optionalString (lib.versionOlder version "2.2.6") ''
> -      (cd $out/share/bash-completion/completions; ln -s zfs zpool)
> +      ${optionalString (lib.versionOlder version "2.2") ''
> +        # Add Bash completions.
> +        install -v -m444 -D -t $out/share/bash-completion/completions contrib/bash_completion.d/zfs
> +        (cd $out/share/bash-completion/completions; ln -s zfs zpool)
> +      ''}

Indeed it seems the completions get installed in current 2.2 without needing to manually install.
