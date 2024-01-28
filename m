From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS with systemd-boot results in "security hole" warnings
Date: Sun, 28 Jan 2024 07:57:11 +0000
Message-ID: <279362.c1913506090@nixpkgs.nixlore.dev>
In-Reply-To: <279362@nixpkgs.nixlore.dev>
References: <279362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/279362#issuecomment-1913506090
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The umask setting is simply silencing the warning without addressing the underlying limitations of FAT.

@eclairevoyant No, not at all. It's true that it doesn't change any permissions on-disk, because FAT doesn't have permissions. But the only reason this is important is the first place is simply to keep non-root users from reading/writing the random-seed, which is accomplished with `umask=0077`. This is the intended solution upstream in systemd, as evidenced [by the way systemd automounts the ESP](https://github.com/systemd/systemd/blob/9561f242821c3838b98f1e679354cb08068ddc30/src/shared/dissect-image.c#L1842).

You cannot encrypt the ESP or (reliably) use any other file system than FAT. UEFI includes protocols for accessing file systems that the firmware supports, which is how systemd-boot accesses `/boot` files. The UEFI spec only requires implementations to support plain FAT, so that's the only kind of storage you can reliably expect systemd-boot to work with. In practice, it often supports NTFS, and you can load custom file system drivers like those [from `efifs`](https://github.com/pbatard/efifs), but 1) This is not the intended design, and 2) I'm not aware of any encrypted storage drivers for UEFI.
