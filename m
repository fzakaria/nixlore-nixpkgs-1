From: "dcarosone" <dcarosone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/zfs: check pool state with -d, like import
Date: Fri, 08 Dec 2023 00:00:12 +0000
Message-ID: <272794.c1846287861@nixpkgs.nixlore.dev>
In-Reply-To: <272794@nixpkgs.nixlore.dev>
References: <272794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272794#issuecomment-1846287861
X-GitHub-Login: dcarosone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On one system I have two pools I want imported at boot: `rpool` added via the `filesystems.*` detection in stage1, and a secondary on an internal sata ssd, imported in stage2 via `boot.zfs.extraPools = [ "opool" ];`.

Without this patch, the `zfs-import-opool` systemd unit hangs for ~ 1m15s before importing, and the disk lightls flicker each second. Adding some debug confirms that this is looping 60 times around the `poolReady()` check and 1s sleep, before importing successfully. It also confirms that the `-d` argument makes the difference:
* a plain `zpool import` (as used by the ready check) sees no pools ready to import
* a `zpool import -d …` sees the pool ONLINE and ready to import, from the first iteration.

However, I'm still not sure why. I don't see the same behaviour interactively after login. I don't see the same behaviour on another system with the same setup. There's something going on with the `zpool import` command I don't yet understand. Guesses include some difference of state in the `zpool.cache` file, or perhaps with the way the disks are labelled between systems, but I haven't had the time and energy to pursue this all the way to full diagnosis just yet, since it involves rebooting my main workstation each time.  I would like to.

Regardless, this makes the two import attempts symmetrical and seems like a correct change.
