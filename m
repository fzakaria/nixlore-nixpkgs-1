From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] bcachefs: update comments, release-notes, only use IFS for bcachefs, update bcachefs-tools and module
Date: Tue, 09 Jan 2024 15:24:06 +0000
Message-ID: <279852.rc1446234489@nixpkgs.nixlore.dev>
In-Reply-To: <279852.patch.d86395db78fc@nixpkgs.nixlore.dev>
References: <279852@nixpkgs.nixlore.dev> <279852.patch.d86395db78fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279852#discussion_r1446234489
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/stage-1-init.sh b/nixos/modules/system/boot/stage-1-init.sh
> @@ -86,10 +86,15 @@ touch /etc/initrd-release
> [...]
> +    # Split device string using ':' as a delimiter, bcachefs uses
> +    # this for multi-device filesystems, i.e. /dev/sda1:/dev/sda2:/dev/sda3
>      local IFS=':'
>  
> +    # bcachefs is the only known use for this at the moment
> +    # Preferrably, the 'UUID=' syntax should be enforced, but
> +    # this is kept for compatibility reasons
> +    if [ "$fsType" != bcachefs ]; then IFS=""; fi

Using ``unset`` on ``IFS`` here will break the entire init, so we just set it to empty instead.
I'm guessing there's a global ``IFS`` set somewhere.
