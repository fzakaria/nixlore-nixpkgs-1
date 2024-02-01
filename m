From: "XenGi" <XenGi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos: regression bcachefs cannot be used with /dev/disk/by-* anymore
Date: Thu, 01 Feb 2024 11:46:55 +0000
Message-ID: <268123.c1921143628@nixpkgs.nixlore.dev>
In-Reply-To: <268123@nixpkgs.nixlore.dev>
References: <268123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/268123#issuecomment-1921143628
X-GitHub-Login: XenGi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Even without any encryption, mounting a multi device bcachefs seems to be not possible. I can mount it with `mount -t bcachefs /dev/sdb:/dev/sdb /data` but not with a UUID. Using `UUID=foo` and `/dev/disk/by-uuid/foo` leads to the same error: `ch2_fs_open() bch_fs_open err opening /dev/sdb: insufficient_devices_to_start`

I also tried using `fileSystems."/data".devices = "/dev/sdb:/dev/sdb";` but that also didn't work. I'm still experimenting but haven't found any solution so far.

Seems like I'm running into https://github.com/systemd/systemd/issues/8234. So I guess we have to wait until that is solved.
