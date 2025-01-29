From: "deepanchal" <deepanchal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd: "Freezing execution" when upgrading
Date: Wed, 29 Jan 2025 21:57:20 +0000
Message-ID: <375376.c2622948795@nixpkgs.nixlore.dev>
In-Reply-To: <375376@nixpkgs.nixlore.dev>
References: <375376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/375376#issuecomment-2622948795
X-GitHub-Login: deepanchal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found a fix to my issue in this comment https://github.com/nix-community/impermanence/issues/253#issuecomment-2614528056

In a gist, systemd needs /usr on boot and my impermanence setup wipes root on every boot so I had to add a placeholder dir to impermanence list of dirs and rebuild my system to fix the issue. Also I am sorry for taking over this issue with my similar issue.

```nix
  environment.persistence."/persist" = {
    hideMounts = true;
    directories = [
      "/etc/NetworkManager/system-connections"
      "/etc/nixos"
      "/etc/wireguard"

      "/var/log"
      "/var/cache/tuigreet" # Persist tuigreet sessions
      "/var/db/sudo/lectured" # Remember lectured sudo users
      "/var/lib/bluetooth"
      "/var/lib/nixos"
      # "/var/lib/docker" # handled by ext4 fs mount for docker from /btr_pool/@dumps/docker-volume.img
      "/var/lib/libvirt"
      "/var/lib/alsa"
      "/var/lib/upower"
      "/var/lib/systemd"

      # Systemd requires /usr dir to be populated
      # See: https://github.com/nix-community/impermanence/issues/253
      "/usr/systemd-placeholder"
    ];

    # ...
};
```
