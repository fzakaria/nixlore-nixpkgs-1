From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/xen: refactor dom0 configuration
Date: Sun, 08 Sep 2024 22:05:15 +0000
Message-ID: <324911.rc1749373220@nixpkgs.nixlore.dev>
In-Reply-To: <324911.rc1749370787@nixpkgs.nixlore.dev>
References: <324911@nixpkgs.nixlore.dev> <324911.rc1749370787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324911#discussion_r1749373220
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/xen-boot-builder.sh b/nixos/modules/virtualisation/xen-boot-builder.sh
> @@ -0,0 +1,165 @@
> [...]
> +
> +# Get the current Xen generations and store them in an array. This will be used
> +# for displaying the diff later, if xenBootBuilder was called with `--report`.
> +# We also delete the current Xen entries here, as they'll be rebuilt later if
> +# the corresponding NixOS generation still exists.
> +mapfile -t preGenerations < <(find "$efiMountPoint"/loader/entries -type f -name 'xen-*.conf' | sort -V | sed 's/\/loader\/entries\/nixos/\/loader\/entries\/xen/g' | sed 's/^.*\/xen/xen/g' | sed 's/.conf$//g')
> +if [ "$1" = "--debug" ]; then
> +    if ((''${#preGenerations[@]} == 0)); then

oops. fixed.
