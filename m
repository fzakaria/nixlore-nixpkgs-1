From: "alejandro-angulo" <alejandro-angulo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Digital Ocean image does not build
Date: Mon, 27 May 2024 15:29:19 +0000
Message-ID: <308404.c2133699882@nixpkgs.nixlore.dev>
In-Reply-To: <308404@nixpkgs.nixlore.dev>
References: <308404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/308404#issuecomment-2133699882
X-GitHub-Login: alejandro-angulo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I'm running into this same issue. Here's the output I'm seeing

```
Booting from ROM...
Probing EDD (edd=off to disable)... oloading kernel modules...
mounting Nix store...
mounting host's temporary directory...
starting stage 2 (/nix/store/hwp2r3d1w6zzsvca7ir4yaw1v8kqxwgk-vm-run-stage2)
tune2fs 1.47.0 (5-Feb-2023)
Setting maximal mount count to -1
Setting interval between checks to 0 seconds
Setting time filesystem last checked to Mon May 27 06:45:15 2024

dirname: missing operand
Try 'dirname --help' for more information.
mkdir: missing operand
Try 'mkdir --help' for more information.
[    2.428712] reboot: Power down
```

I worked around this by adding the following to my configuration:

```nix
boot.loader.grub.devices = lib.mkForce ["/dev/vda"];
boot.loader.grub.device = "/dev/vda";
```
