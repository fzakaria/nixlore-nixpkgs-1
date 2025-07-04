From: "simaotwx" <simaotwx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/system/boot/systemd/sysupdate.nix: Missing features config
Date: Fri, 04 Jul 2025 11:49:04 +0000
Message-ID: <422392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/422392
X-GitHub-Login: simaotwx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We have a few configs for sysupdate:

        systemd.sysupdate.transfers
        systemd.sysupdate.timerConfig
        systemd.sysupdate.reboot.timerConfig
        systemd.sysupdate.reboot.enable
        systemd.sysupdate.enable

However, `systemd.sysupdate.features` is missing to make `systemd.sysupdate.transfers.*.Transfer.Features` work as systemd-sysupdate requires a `*.feature` file to be created for `Features` to work in transfers.

See https://www.freedesktop.org/software/systemd/man/257/sysupdate.features.html

Both 25.05 and 25.11 (unstable) is affected.

I'd love to see the features config implemented.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/422392
