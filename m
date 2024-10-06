From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/image/amazon: introduce
Date: Sun, 06 Oct 2024 20:27:06 +0000
Message-ID: <346940.rc1789238791@nixpkgs.nixlore.dev>
In-Reply-To: <346940.patch.d4289688b16f@nixpkgs.nixlore.dev>
References: <346940@nixpkgs.nixlore.dev> <346940.patch.d4289688b16f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346940#discussion_r1789238791
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/image/amazon.nix b/nixos/modules/image/amazon.nix
> @@ -0,0 +1,91 @@
> [...]
> +        mount $rootDisk $mountPoint
> +        mkdir -p $mountPoint/boot
> +        mount /dev/vda1 $mountPoint/boot
> +
> +        export HOME=$TMPDIR
> +
> +        # make profile. Wish this was done outside of the VM
> +        mkdir -p $mountPoint/nix/var/nix/profiles

It would be nice if this profile setup code could happen outside of the VM. Any non-appliance image we build with repart needs this.
