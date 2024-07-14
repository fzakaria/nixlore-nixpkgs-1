From: "CyberShadow" <CyberShadow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nix-channel: do not set empty nix-path when disabling channels
Date: Sun, 14 Jul 2024 18:13:04 +0000
Message-ID: <323613.rc1677181188@nixpkgs.nixlore.dev>
In-Reply-To: <323613.rc1677177188@nixpkgs.nixlore.dev>
References: <323613@nixpkgs.nixlore.dev> <323613.rc1677177188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323613#discussion_r1677181188
X-GitHub-Login: CyberShadow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/nix-channel.nix b/nixos/modules/config/nix-channel.nix
> @@ -94,10 +95,22 @@ in
> [...]
> +            echo "Delete the above directory to prevent this." 1>&2
> +        fi
> +        if [ -e "/nix/var/nix/profiles/per-user/root/channels" ]; then
> +            echo "WARNING: /nix/var/nix/profiles/per-user/root/channels exists, but channels have been disabled." 1>&2
> +            echo "Due to https://github.com/NixOS/nix/issues/9574, Nix may still use these channels when NIX_PATH is unset." 1>&2
> +            echo "Delete the above directory to prevent this." 1>&2
> +        fi
> +      '');

Yes, good idea. Even though we can't enumerate all possible values of `HOME` that Nix could be invoked with, we could at least check the home directories in the user catalog. Added.
