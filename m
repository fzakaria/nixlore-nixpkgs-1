From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/stage-1.init.sh: Prevent unsafe remount and correct fstab syntax
Date: Wed, 27 Nov 2024 21:09:06 +0000
Message-ID: <358035.rc1861248136@nixpkgs.nixlore.dev>
In-Reply-To: <358035.patch.cdd13ce662da@nixpkgs.nixlore.dev>
References: <358035@nixpkgs.nixlore.dev> <358035.patch.cdd13ce662da@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358035#discussion_r1861248136
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/stage-1-init.sh b/nixos/modules/system/boot/stage-1-init.sh
> @@ -423,8 +423,15 @@ mountFS() {
> [...]
> -    mount "/mnt-root$mountPoint" -o "remount,$optionsPrefixed"
> +    # issue. This should only be done for bind and rbind mountpoints because other
> +    # filesystems may have limitations or may not support remount.
> +    local IFS=,
> +    for opt in $options; do
> +        if [[ "$opt" = bind || "$opt" = rbind ]]; then
> +            mount "/mnt-root$mountPoint" -o "remount,$optionsPrefixed"
> +            return

Surely this needs to be `break`, not `return`, right? You're exiting the whole function with `return`, not just the loop.
