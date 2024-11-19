From: "wueestry" <wueestry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nextcloud non-default datadir results in empty configuration directory
Date: Tue, 19 Nov 2024 05:20:26 +0000
Message-ID: <356973.c2484732106@nixpkgs.nixlore.dev>
In-Reply-To: <356973@nixpkgs.nixlore.dev>
References: <356973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/356973#issuecomment-2484732106
X-GitHub-Login: wueestry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What do you mean exactly? If I `umount` the datadir and then restart `nextcloud-setup.service` manually, there is nothing, just the empty mount folder. If I then rebuild the system the drive is then mounted automatically again.

This is how I currently mount the filesystem
```
  fileSystems."/mnt/storage" = {
    device = "/dev/disk/by-uuid/4ece4a2c-f2bb-4017-84e7-072233329253";
    fsType = "btrfs";
  };
```

I also have tried if adding
```
  systemd.services."nextcloud-setup" = {
    requires = ["mnt-storage.mount"];
    after = ["mnt-storage.mount"];
  };
```
could help solving the timing issue. But no luck.

My current workaround is using a bind mount, which works, but is probably not the most elegant solution.
```
    fileSystems."/var/lib/nextcloud" = {
      device = "/mnt/storage/nextcloud";
      options = [ "bind" ];
    };
```
