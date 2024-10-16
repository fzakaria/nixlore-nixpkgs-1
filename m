From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/etc-overlay: avoid rebuilding the initrd every time the etc contents change
Date: Wed, 16 Oct 2024 15:48:08 +0000
Message-ID: <340722.rc1803379935@nixpkgs.nixlore.dev>
In-Reply-To: <340722.rc1799503740@nixpkgs.nixlore.dev>
References: <340722@nixpkgs.nixlore.dev> <340722.rc1799503740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340722#discussion_r1803379935
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd/initrd.nix b/nixos/modules/system/boot/systemd/initrd.nix
> @@ -550,12 +560,50 @@ in {
> [...]
>            fi
>            echo 'NEW_INIT=' > /etc/switch-root.conf
> +        '';
> +      };
> +
> +      # We need to propagate /run for things like /run/booted-system
> +      # and /run/current-system.
> +      mounts = [

I included it in the first commit, as it is part of the change that splits the activation service into two services. I feel that this mount does not really belong in either, so that's why I made it into its own independent mount unit.
