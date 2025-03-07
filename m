From: "Petrusion" <Petrusion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Revert #16903 zfs: Force sync on shutdown
Date: Fri, 07 Mar 2025 21:35:19 +0000
Message-ID: <343014.c2707504467@nixpkgs.nixlore.dev>
In-Reply-To: <343014@nixpkgs.nixlore.dev>
References: <343014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/343014#issuecomment-2707504467
X-GitHub-Login: Petrusion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@matdibu @Baughn I think this issue should be re-opened because https://github.com/NixOS/nixpkgs/pull/16903 is not needed anymore. Years after https://github.com/NixOS/nixpkgs/pull/16903, https://github.com/NixOS/nixpkgs/pull/170123 was merged which added `zpool sync` to the shutdown process.

Calling `zpool sync` during shutdown eliminates the need for https://github.com/NixOS/nixpkgs/pull/16903.

Here is how I tested that `zpool sync` works on datasets with `sync=disabled`:

1. Increased `zfs_txg_timeout` to `180` by setting `boot.extraModprobeConfig = "options zfs zfs_txg_timeout=180";` (so that a transaction group timeout wouldn't interfere with the test)
2. Created a dataset with `sync=disabled` on a USB hard drive (let's call it `usbhdd/test`)
3. Rebooted and made sure `cat /sys/module/zfs/parameters/zfs_txg_timeout` prints `180`
4. Mounted `usbhdd/test`
5. Copied some random file from my downloads folder, few kB in size, onto it
6. A few seconds after the copy was done, yanked the USB cable out of the computer
7. Rebooted, reconnected the USB drive, and mounted `usbhdd/test` again, the file was missing
8. Repeated step 5, called `zpool sync` (the hard drive started audibly working at this time)
9. As soon as `zpool sync` returned, yanked the USB cable out of the computer
10. Rebooted, reconnected the USB drive, and mounted `usbhdd/test` again, the file was there (with undamaged content)
