From: "axelsimon" <axelsimon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/system/boot/luksroot.nix: cryptsetup-askpass never exits
Date: Mon, 29 Sep 2025 12:25:14 +0000
Message-ID: <413165.c3346653725@nixpkgs.nixlore.dev>
In-Reply-To: <413165@nixpkgs.nixlore.dev>
References: <413165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/413165#issuecomment-3346653725
X-GitHub-Login: axelsimon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rnhmjoj Fair enough. Here are the relevant parts:
`hosts/rpi4/configuration.nix`
```nix
boot.initrd.network.enable = true;
boot.initrd.network.ssh = {
    enable = true;
    port = 2200;
    shell = "/bin/cryptsetup-askpass";
    authorizedKeys = [
      "ssh-ed25519 AAAACblablabla"
    ];
    hostKeys = [ "${config.sops.secrets.ssh_host_ed25519_key_initrd.path}" ];
  };
```
`boot.initrd.luks.devices` defines no devices, as i understand this is only needed for non-root fs devices you need decrypted and present at boot. I may be wrong, but it rebooted ok only weeks ago with this configuration.

The LUKS root It was however initially defined at install time using disko and nixos-anywhere:
`hosts/rpi4/disk-configuration.nix`
```nix
disko.devices = {
    disk = {
      usb-drive = {
        type = "disk";
        device = "/dev/disk/by-id/usb-blabla";
        content = {
          type = "gpt";
          partitions = {
            ESP = {
              <snip>
              };
            };
            luks = {
              size = "100%";
              content = {
                type = "luks";
                name = "cryptroot";
                passwordFile = "/tmp/secret.key"; # Interactive
                settings = {
                  allowDiscards = true;
                };
              content = {
              etc.
```
All this said, having now rebooted the machine connected to the screen, i can see further errors
> xHCI host controller not responding, assume dead
> HC died; cleaning up

The machine is a raspberry pi 4, and i see [this issue](https://github.com/raspberrypi/linux/issues/3404) from a while back with the same error.

Entering the passphrase, i also see on screen another error i didn't see over SSH:
> Verifying passphrase for /dev/disk/by-partlabel/disk-usb-drive-luks... Device /dev/disk/by-partlabel/disk-usb-drive-luks does not exist or access denied.

Considering that 3 days ago, i "randomly" managed to get `cryptsetup-askpass` to accept the passphrase and the machine booted, but was in a weird state: some services were running, others not, and almost all binaries would fail to work with I/O errors or `ls not found` type errors, i'm thinking this is a USB error.

I tested the drive on my laptop and it looks absolutely fine.

All of this leads me to think that there is an issue in the kernel used by the initrd that prevents proper access to the USB device that this machine uses at system drive / root fs.
