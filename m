From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/systemd/initrd: mounts too much
Date: Wed, 09 Jul 2025 14:18:02 +0000
Message-ID: <423790.c3052852016@nixpkgs.nixlore.dev>
In-Reply-To: <423790@nixpkgs.nixlore.dev>
References: <423790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/423790#issuecomment-3052852016
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`/var` is present in the initrd `fstab` because

```nix
    # Check whenever fileSystem is needed for boot.  NOTE: Make sure
    # pathsNeededForBoot is closed under the parent relationship, i.e. if /a/b/c
    # is in the list, put /a and /a/b in as well.
    pathsNeededForBoot = [
      "/"
      "/nix"
      "/nix/store"
      "/var"
      "/var/log"
      "/var/lib"
      "/var/lib/nixos"
      "/etc"
      "/usr"
    ];
    fsNeededForBoot = fs: fs.neededForBoot || elem fs.mountPoint pathsNeededForBoot;
```

`/var/log` doesn’t seem like it should be load‐bearing, but `/var/lib/nixos` is required for `update-users-groups.pl` and `userborn` with immutable `/etc`, so maybe it is kind of important to have there. I don’t understand our boot ordering well enough to say with confidence.
