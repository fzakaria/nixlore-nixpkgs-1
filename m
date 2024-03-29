From: "truatpasteurdotfr" <truatpasteurdotfr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: MacBookPro12,1 hang on poweroff/reboot when zfs module is added
Date: Fri, 29 Mar 2024 21:02:10 +0000
Message-ID: <300080.c2027734294@nixpkgs.nixlore.dev>
In-Reply-To: <300080@nixpkgs.nixlore.dev>
References: <300080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/300080#issuecomment-2027734294
X-GitHub-Login: truatpasteurdotfr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have remove the recommended line from the configuration file:
`boot.kernelPackages = config.boot.zfs.package.latestCompatibleLinuxPackages; `

And the v20 poweroff and reboot without hanging.
```
Version 19 -> 20:
  initrd-linux: 6.7.10 → 6.1.82, -163.5 KiB
  kernel: -334.5 KiB
  linux: 6.7.10, 6.7.10-modules → 6.1.82, 6.1.82-modules, -15245.4 KiB
  nixos-system-mbp121: 23.11.5648.44733514b72e → 23.11.5742.219951b495fc
  zfs-kernel: 2.2.3-6.7.10 → 2.2.3-6.1.82, -184.1 KiB
```
dmesg attached is no longer reporting the `BUG: kernel NULL pointer dereference` error.
[dmesg.v20.txt](https://github.com/NixOS/nixpkgs/files/14808553/dmesg.v20.txt)

kernel 6.7.10 bug?
