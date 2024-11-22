From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/stage-1.init.sh: Prevent unsafe remount and correct fstab syntax
Date: Fri, 22 Nov 2024 23:01:54 +0000
Message-ID: <358035.rc1854857397@nixpkgs.nixlore.dev>
In-Reply-To: <358035.patch.cdd13ce662da@nixpkgs.nixlore.dev>
References: <358035@nixpkgs.nixlore.dev> <358035.patch.cdd13ce662da@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358035#discussion_r1854857397
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/stage-1-init.sh b/nixos/modules/system/boot/stage-1-init.sh
> @@ -423,8 +423,15 @@ mountFS() {
> [...]
>      # security issue (e.g. "nosuid"). Remounting the partition seems to fix the
> -    # issue.
> -    mount "/mnt-root$mountPoint" -o "remount,$optionsPrefixed"
> +    # issue. This should only be done for bind and rbind mountpoints because other
> +    # filesystems may have limitations or may not support remount.
> +    local IFS=,
> +    for opt in $options; do
> +        if [ "$opt" = bind ] || [ "$opt" = rbind ]; then

Why not this?

```suggestion
        if [[ "$opt" = bind || "$opt" = rbind ]]; then
```
