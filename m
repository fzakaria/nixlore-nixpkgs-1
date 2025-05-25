From: "Naxdy" <Naxdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/btrfs: per-filesystem scrub timer support
Date: Sun, 25 May 2025 09:04:19 +0000
Message-ID: <410719.c2907705653@nixpkgs.nixlore.dev>
In-Reply-To: <410719@nixpkgs.nixlore.dev>
References: <410719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/410719#issuecomment-2907705653
X-GitHub-Login: Naxdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All that `services.btrfs.autoScrub` does is create an entry under `systemd.timers.btrfs-scrub-[filesystemName]` for every filesystem you have, see:

https://github.com/NixOS/nixpkgs/blob/e45cc57f147166d98f2f07c5b2a5d0d069dff7c8/nixos/modules/tasks/filesystems/btrfs.nix#L140-L158

Note that the filesystem name is sanitized using `escapeSystemdPath`, so e.g. `/` would create a timer named `btrfs-scrub--`.

So you can just modify the `timerConfig` of these services manually, if you want. For example:

```nix
services.btrfs.autoScrub = {
  enable = true;
  interval = "monthly";
  fileSystems = [
    "/"
    "/foo"
  ];
};

# scrub `/` weekly instead of monthly
systemd.timers.btrfs-scrub--.timerConfig = {
  OnCalendar = lib.mkForce "weekly";
};
```
