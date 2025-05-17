From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/stage-2-init: support nosuid/nodev mount options for /nix/store
Date: Sat, 17 May 2025 03:18:58 +0000
Message-ID: <406184.rc2093864886@nixpkgs.nixlore.dev>
In-Reply-To: <406184.patch.4e440ec12443@nixpkgs.nixlore.dev>
References: <406184@nixpkgs.nixlore.dev> <406184.patch.4e440ec12443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406184#discussion_r2093864886
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/stage-2-init.sh b/nixos/modules/system/boot/stage-2-init.sh
> @@ -61,25 +61,42 @@ else
> [...]
> +    if ! [[ "$current_opts" =~ (^|,)"$mount_opt"(,|$) ]]; then
> +        missing_opts+=("$mount_opt")
>      fi
> -fi
> +done
>  
> +# only change the mount options if any need changing
> +if [[ ${#missing_opts[@]} != 0 ]]; then

No need for `[[` here: `if [ ${#missing_opts[@]} -gt 0 ]; then` is sufficient
