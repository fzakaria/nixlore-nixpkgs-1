From: "poscat0x04" <poscat0x04@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Allow disabling zfs `devNodes` (i.e. disabling the `-d` flag during `zpool import`)
Date: Wed, 11 Dec 2024 07:56:35 +0000
Message-ID: <364159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/364159
X-GitHub-Login: poscat0x04
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By default zfs uses libblkid to find devices to import, this should suffice for most cases so I don't see the necessity of using `devNodes`. In fact zfs [will not use](https://github.com/openzfs/zfs/blob/e0039c70573e455f4745a83b7d5a6a5f6f2e58a8/lib/libzutil/zutil_import.c#L1823-L1840) libblkid if you manually specify a search dir and there are cases where this can lead to problems: https://github.com/NixOS/nixpkgs/issues/156897.

I would argue that zfs should default to not using the `-d` flag.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/364159
