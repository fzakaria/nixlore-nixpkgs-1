From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nix-channel: do not set empty nix-path when disabling channels
Date: Sun, 14 Jul 2024 20:10:45 +0000
Message-ID: <323613.rc1677197864@nixpkgs.nixlore.dev>
In-Reply-To: <323613.rc1677177188@nixpkgs.nixlore.dev>
References: <323613@nixpkgs.nixlore.dev> <323613.rc1677177188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323613#discussion_r1677197864
X-GitHub-Login: roberth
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

That easily catches 99% of users in my estimate, and that's a big win. :+1:
