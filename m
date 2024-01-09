From: "pjones" <pjones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] bcachefs: update comments, release-notes, only use IFS for bcachefs, update bcachefs-tools and module
Date: Tue, 09 Jan 2024 15:30:16 +0000
Message-ID: <279852.rc1446244107@nixpkgs.nixlore.dev>
In-Reply-To: <279852.rc1446234489@nixpkgs.nixlore.dev>
References: <279852@nixpkgs.nixlore.dev> <279852.rc1446234489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279852#discussion_r1446244107
X-GitHub-Login: pjones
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

@Madouura Why set IFS for all file system types, then revert it when the file system isn't bcachefs?  Wouldn't it be simpler to just set it when needed?

```sh
local IFS

if [ "$fsType" = bcachefs ]; then IFS=":"; fi
```
