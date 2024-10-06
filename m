From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/image/amazon: introduce
Date: Sun, 06 Oct 2024 20:27:38 +0000
Message-ID: <346940.rc1789238953@nixpkgs.nixlore.dev>
In-Reply-To: <346940.patch.d4289688b16f@nixpkgs.nixlore.dev>
References: <346940@nixpkgs.nixlore.dev> <346940.patch.d4289688b16f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346940#discussion_r1789238953
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/image/amazon.nix b/nixos/modules/image/amazon.nix
> @@ -0,0 +1,91 @@
> [...]
> +
> +        # make profile. Wish this was done outside of the VM
> +        mkdir -p $mountPoint/nix/var/nix/profiles
> +        ln -s ${config.system.build.toplevel} $mountPoint/nix/var/nix/profiles/system-1-link 
> +        ln -s /nix/var/nix/profiles/system-1-link $mountPoint/nix/var/nix/profiles/system 
> +        ls -l $mountPoint/nix/var/nix/profiles
> +
> +        NIXOS_INSTALL_BOOTLOADER=1 nixos-enter --root $mountPoint -- ${config.system.build.toplevel}/bin/switch-to-configuration boot

Trying to call grub outside of the VM is probably hopeless.   `mkosi` does some crimes that I don't think we can commit in the nix sandbox by using bind mounts and mount namespacing.
