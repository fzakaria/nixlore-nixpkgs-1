From: "kiike" <kiike@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.ddcci-driver: fix build with Linux >= 6.8
Date: Wed, 08 May 2024 14:49:46 +0000
Message-ID: <309948.c2100767263@nixpkgs.nixlore.dev>
In-Reply-To: <309948@nixpkgs.nixlore.dev>
References: <309948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309948#issuecomment-2100767263
X-GitHub-Login: kiike
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for having a look at it! I got started using ddcci recently, and always had to manually send the  `0x37` to the `new_device` and reload the ddcci module anyway, I guess due to me using an Nvidia card. In other words, I always had this "regression", be it with 6.6, or 6.8. I have a quick hack, adapted from an @ElvishJerricco comment in discourse, in order for the module to do the job.

```
{
  boot.extraModulePackages = [
    (pkgs.callPackage ../../packages/ddcci.nix { kernel = config.boot.kernelPackages.kernel; })
  ];
  boot.kernelModules = [ "ddcci_backlight" ];

  services.udev.extraRules = ''
    SUBSYSTEM=="i2c-dev", ACTION=="add", ATTR{name}=="NVIDIA i2c adapter*", TAG+="ddcci", TAG+="systemd", ENV{SYSTEMD_WANTS}+="ddcci@$kernel.service"
  '';

  systemd.services."ddcci@" = {
    scriptArgs = "%i";
    script = ''
      id=$(echo $1 | cut -d "-" -f 2)
      if ${pkgs.ddcutil}/bin/ddcutil getvcp 10 -b $id &>/dev/null ; then
        echo Trying to attach ddcci to $1
        echo ddcci 0x37 > /sys/bus/i2c/devices/$1/new_device

        echo "Sleeping before reloading ddcci_backlight module"
        sleep 1s
        echo "Reloading ddcci_backlight module"
        ${pkgs.kmod}/bin/rmmod ddcci_backlight ddcci
        ${pkgs.kmod}/bin/modprobe ddcci_backlight
        exit $?
      fi
    '';
    serviceConfig.Type = "oneshot";
  };
}
```

Right now, the module, under 6.8, works:

```
 modinfo ddcci_backlight
filename:       /run/booted-system/kernel-modules/lib/modules/6.8.9/extra/ddcci-backlight.ko
alias:          ddcci:monitor-*-*-*-*
license:        GPL
version:        0.4.4
description:    DDC/CI generic monitor backlight driver
author:         Christoph Grenz
srcversion:     003C485E632962EA76A6F9F
depends:        ddcci,backlight
retpoline:      Y
name:           ddcci_backlight
vermagic:       6.8.9 SMP preempt mod_unload
parm:           convenience_symlink:add convenience symlink "ddcci_backlight" to ancestor device in sysfs (default true) (bool)

 lspci | grep VGA; brightnessctl
01:00.0 VGA compatible controller: NVIDIA Corporation GM204 [GeForce GTX 980] (rev a1)
Device 'ddcci4' of class 'backlight':
	Current brightness: 50 (50%)
	Max brightness: 100
```

EDIT: I should emphasize that I am using the proprietary Nvidia drivers:
```
 modinfo nvidia
filename:       /run/booted-system/kernel-modules/lib/modules/6.8.9/misc/nvidia.ko
alias:          char-major-195-*
version:        550.78
supported:      external
license:        NVIDIA
firmware:       nvidia/550.78/gsp_tu10x.bin
firmware:       nvidia/550.78/gsp_ga10x.bin
```
