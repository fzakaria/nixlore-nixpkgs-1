From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Systemd initrd fully merge sbin
Date: Sun, 18 Aug 2024 16:00:38 +0000
Message-ID: <334288.rc1721009078@nixpkgs.nixlore.dev>
In-Reply-To: <334288.patch.208e953381d3@nixpkgs.nixlore.dev>
References: <334288@nixpkgs.nixlore.dev> <334288.patch.208e953381d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334288#discussion_r1721009078
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd/initrd.nix b/nixos/modules/system/boot/systemd/initrd.nix
> @@ -103,8 +103,17 @@ let
> [...]
> +    # Make sure sbin and bin have the same contents, and add extraBin
> +    postBuild = ''
> +      find $out/bin -maxdepth 1 -type l -print0 | xargs --null cp --no-dereference --no-clobber -t $out/sbin/
> +      find $out/sbin -maxdepth 1 -type l -print0 | xargs --null cp --no-dereference --no-clobber -t $out/bin/
> +      ${concatStringsSep "\n" (mapAttrsToList (n: v: ''
> +        ln -sf '${v}' $out/bin/'${n}'
> +        ln -sf '${v}' $out/sbin/'${n}'
> +      '') cfg.extraBin)}

This is just to uphold the invariant that the two have the same contents.
