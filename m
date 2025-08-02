From: "nebulorum" <nebulorum@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: automatic-ripping-machine
Date: Sat, 02 Aug 2025 15:51:27 +0000
Message-ID: <370710.c3146578897@nixpkgs.nixlore.dev>
In-Reply-To: <370710@nixpkgs.nixlore.dev>
References: <370710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/370710#issuecomment-3146578897
X-GitHub-Login: nebulorum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


Ok. This is definitely interesting. I still can't get it to eject but adding this to my hardware config:
```nix
 fileSystems."/run/arm/dev/sr0" = {
    device = "/dev/sr0"; # Replace with your CD-ROM's device path
    fsType = "udf,iso9660"; # Common filesystem for CD-ROMs, adjust if needed
    options = [
      "ro"
      "noauto"
      "user"
      "users"
      "exec"
      "iocharset=utf8"
    ]; # Read-only, don't mount at boot, allow user to mount
  };
```
This improved a bit. Any user can unmount then eject. But the eject still does not work. Also it needs to be:
```
umount /run/arm/dev/sr0
eject /dev/sr0
```

If I try eject like it does: ` sudo -u arm eject --force --cdrom --scsi --verbose /run/arm/dev/sr0` it fails because of the un-mount. I also notices there is a complaint:

```
2025-08-02 17:41:39 ARM: INFO: Starting Disc identification
2025-08-02 17:41:39 ARM: INFO: Mounting disc to: /run/arm/dev/sr0
2025-08-02 17:41:39 ARM: ERROR: Mounting failed! Rip might have problems
```
So it feels that A.R.M expects to mount the drive itself. But I noticed that the auto-mount pokes ARM with the drive mounted.
