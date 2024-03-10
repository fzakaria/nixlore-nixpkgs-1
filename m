From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `Timed out waiting for device /dev/gpt-auto-root.` on aarch64-linux VM (systemd stage 1 + zfs + remote unlocking)
Date: Sun, 10 Mar 2024 07:44:07 +0000
Message-ID: <293586.c1987126854@nixpkgs.nixlore.dev>
In-Reply-To: <293586@nixpkgs.nixlore.dev>
References: <293586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/293586#issuecomment-1987126854
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What kernel are you using?

I'm using the default kernel (`pkgs.linuxPackages`)

> I don't think there's any nixos kernel that does `CONFIG_EFIVAR_FS=y`, but that _would_ be one explanation.

Looks like the default kernel actually do have this:
```
% zgrep EFIVAR /proc/config.gz
CONFIG_EFIVAR_FS=y
```

This is probably the reason it gets enabled: https://github.com/torvalds/linux/blob/005f6f34bd47eaa61d939a2727fc648e687b84c1/arch/arm64/configs/defconfig#L1590
