From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/installer: Allow setting a password on cmdline for pxe boot
Date: Sun, 24 Nov 2024 16:44:14 +0000
Message-ID: <358722.rc1855490232@nixpkgs.nixlore.dev>
In-Reply-To: <358722.rc1855488942@nixpkgs.nixlore.dev>
References: <358722@nixpkgs.nixlore.dev> <358722.rc1855488942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358722#discussion_r1855490232
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/netboot/netboot.nix b/nixos/modules/installer/netboot/netboot.nix
> @@ -141,6 +141,17 @@ with lib;
> [...]
>          touch /etc/NIXOS
>          ${config.nix.package}/bin/nix-env -p /nix/var/nix/profiles/system --set /run/current-system
> +
> +        # Set password for user nixos if specified on cmdline
> +        # Allows using nixos-anywhere in headless environments
> +        for o in $(</proc/cmdline); do
> +          case "$o" in
> +            live.nixos.passwd=*)

Here is some untested code:

```
#!/bin/bash

# Precomputed SHA-512 password hash for "foo"
PRECOMPUTED_HASH='$6$someSalt$5bPlhBOL/PV.CWzi4UUE0DXQeWawY/kD1uYBdX.h2/s5XPz.vGmvCDmdDlEKZq8nCtOdXIuGFS9Hi0uEaRBnq.'

# File to check
SHADOW_FILE="/etc/shadow"

# Function to update the root password hash
update_root_password() {
    if [ "$(id -u)" -ne 0 ]; then
        echo "This script must be run as root!"
        exit 1
    fi

    if grep -q '^root::' "$SHADOW_FILE"; then
        echo "Root password is not set. Updating..."
        sed -i "s/^root::/root:${PRECOMPUTED_HASH}:/" "$SHADOW_FILE"
        echo "Root password updated successfully."
    else
        echo "Root password is already set. No action needed."
    fi
}

update_root_password
```

You might need to run it as an activation script after `/etc/passwd` has been populated.
Here is a snippet how sops-nix install secrets after user have been created. The password adding code should be run in a similar way.


https://github.com/Mic92/sops-nix/blob/53c853fb1a7e4f25f68805ee25c83d5de18dc699/modules/sops/default.nix#L451

You would also need to duplicate it for userborn/sysusers in a systemd service: https://github.com/Mic92/sops-nix/blob/53c853fb1a7e4f25f68805ee25c83d5de18dc699/modules/sops/default.nix#L436
