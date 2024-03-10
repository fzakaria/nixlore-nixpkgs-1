From: "arsfeld" <arsfeld@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nextcloud installation is broken after update to latest unstable
Date: Sun, 10 Mar 2024 23:59:56 +0000
Message-ID: <294588.c1987419630@nixpkgs.nixlore.dev>
In-Reply-To: <294588@nixpkgs.nixlore.dev>
References: <294588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/294588#issuecomment-1987419630
X-GitHub-Login: arsfeld
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Which component raised the error? I.e. `nextcloud-setup`? `systemd-tmpfiles`? And I'd like to see logs of that.

The only component I saw having issues was Nextcloud, I only later discovered it was caused by `systemd-tmpfiles`. 

Here's the logs for `systemd-tmpfiles`:

```
Mar 01 10:34:04 storage systemd-tmpfiles[3203]: Detected unsafe path transition /mnt/data/files (owned by 8675309) → /mnt/data/files/Nextcloud (owned by nextcloud) during canonicalization of mnt/data/files/Nextcloud.
Mar 01 10:34:04 storage systemd-tmpfiles[3203]: Detected unsafe path transition /mnt/data/files (owned by 8675309) → /mnt/data/files/Nextcloud (owned by nextcloud) during canonicalization of mnt/data/files/Nextcloud.
Mar 01 10:34:04 storage systemd-tmpfiles[3203]: Detected unsafe path transition /mnt/data/files (owned by 8675309) → /mnt/data/files/Nextcloud (owned by nextcloud) during canonicalization of mnt/data/files/Nextcloud/config.
```

I have `/mnt/data/files` mounted as a ZFS dataset, my Nextcloud datadir was set to `/mnt/data/files/Nextcloud`
 
> So, Nextcloud lives in a `/nextcloud` directory which is its own dataset? Is it mounted at boot (i.e. in stage1) or in stage2 with a systemd service?

It's mounted through:
```
  fileSystems."/mnt/data/files" = {
    device = "data/files";
    fsType = "zfs";
    options = ["zfsutil" "X-mount.mkdir"];
  };
```

I believe this is mounted through systemd at stage2?
 
> I'm afraid I'm not following. Why do you need to copy _to_ `/var/lib/nextcloud/config` after removing the option? That's the default?

Ah yeah, so I misunderstood `config.php`, I thought it was also automatically created. What I meant by copying is restoring it from backup as you suggested, which indeed worked.

Let me know if this helps. I have it working now without specifying a `datadir` and having a symlink of `data` instead. But I can investigate further if needed.
