From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/system/boot/luksroot.nix: cryptsetup-askpass never exits
Date: Wed, 04 Jun 2025 21:10:58 +0000
Message-ID: <413165.c2941488923@nixpkgs.nixlore.dev>
In-Reply-To: <413165@nixpkgs.nixlore.dev>
References: <413165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/413165#issuecomment-2941488923
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For reference, the relevant options of my configurations are:
```nix
boot.initrd.network.enable = true;

boot.initrd.network.ssh = {
  enable = true;
  authorizedKeys = [ ... ];
  hostKeys = [ ... ];
};

boot.initrd.luks.devices.crypt = {
  device  = "/dev/disk/by-uuid/...";
  bypassWorkqueues = true;
  fallbackToPassword = true;
  preOpenCommands = ''
    mkdir /mnt
    waitDevice /dev/disk/by-label/usb
    mount -t ext4 /dev/disk/by-label/usb /mnt
  '';
  keyFile = "/mnt/boot.key";
}
```
