From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/azure: add Gen 2 VM, aarch64 and accelerated networking support
Date: Tue, 26 Nov 2024 00:01:53 +0000
Message-ID: <333508.c2499279323@nixpkgs.nixlore.dev>
In-Reply-To: <333508@nixpkgs.nixlore.dev>
References: <333508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333508#issuecomment-2499279323
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks for having tested this with a gen v1, I wonder if there is a way to access systemd-boot's generation for gen2 during boot, I haven't seen any documentation about that, I believe most Azure images are using GRUB for gen v1 or v2.

@AkechiShiro Yes, it's possible.

For example, I use this config to achive with `systemd-boot` on an Azure V2 VM (on https://github.com/rudesome/nixos-on-azure/ instead of on this PR, since I'm on `nixos-24.05`, but the result should be equivalent):

```nix
    # Note that using `systemd-boot` breaks `switch-to-configuration boot`
    # (but not `nixos-rebuild`), see https://github.com/NixOS/nixpkgs/issues/82851:
    # > * For systemd boot, the new generation is not even accessible through the default boot entry.
    # The problem there is that `switch-to-configuration boot` only creates
    # bootloader entries that are system profiles, and does itself NOT create
    # system profiles.
    # This will only be fixed with the new `apply` script in NixOS >= 25.05.
    # Until then, we manually create a new system profile:
    # We must run manually during the deployment (before `switch-to-configuration boot`):
    #
    #     N=$(ls -1 /nix/var/nix/profiles | sed -nE 's/system-([0-9]+)-link/\1/p' | sort --numeric-sort | tail -n1) ; NEW_SYSTEM_LINK="/nix/var/nix/profiles/system-$((N+1))-link" ; ln -s "$STORE_PATH" "$NEW_SYSTEM_LINK" && nix-env -p /nix/var/nix/profiles/system --set "$NEW_SYSTEM_LINK"
    #     ls -la /nix/var/nix/profiles  # verify output
    #     $STORE_PATH/bin/switch-to-configuration boot
    #
    # Be aware of also this issue regarding `gcroots`:
    #     https://github.com/NixOS/nixpkgs/issues/73812

    # nixpkgs's `azure-common.nix` sets this to 0 for speediest boot times,
    # but we want to see the menu to be able to rollback from the serial console.
    boot.loader.timeout = (lib.mkOverride 99) 5;
    boot.loader.systemd-boot.enable = true;
    boot.loader.efi.canTouchEfiVariables = true;
```

![Screenshot from 2024-11-25 20-35-27](https://github.com/user-attachments/assets/736d3665-3917-4de0-9a06-09cef15a6da7)
