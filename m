From: "Fuuzetsu" <Fuuzetsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos: alsa-store.service crashes because `/var/lib/alsa/asound.state` does not exist
Date: Thu, 11 Jul 2024 07:10:09 +0000
Message-ID: <319809.c2222199084@nixpkgs.nixlore.dev>
In-Reply-To: <319809@nixpkgs.nixlore.dev>
References: <319809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/319809#issuecomment-2222199084
X-GitHub-Login: Fuuzetsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I updated my NixOS to very recent master and now when it tries to switch over, I get

```
stopping the following units: accounts-daemon.service
activating the configuration...
setting up /etc...
reloading user units for shana...
restarting sysinit-reactivation.target
reloading the following units: dbus.service
restarting the following units: polkit.service
starting the following units: accounts-daemon.service
the following new units were started: libvirtd.service
warning: the following units failed: alsa-store.service

× alsa-store.service - Store Sound Card State
     Loaded: loaded (/etc/systemd/system/alsa-store.service; enabled; preset: enabled)
     Active: failed (Result: exit-code) since Thu 2024-07-11 16:07:08 JST; 136ms ago
    Process: 249378 ExecStartPre=/nix/store/dhv5gh89him9a7ddr56cqg87zfkmjihp-coreutils-9.5/bin/mkdir -p /var/lib/alsa (code=exited, status=0/SUCCESS)
    Process: 249382 ExecStart=/nix/store/kkca6yxi479ji5zirgvkbgas94bgksc3-alsa-utils-1.2.10/sbin/alsactl restore --ignore (code=exited, status=99)
   Main PID: 249382 (code=exited, status=99)
         IP: 0B in, 0B out
        CPU: 8ms

Jul 11 16:07:08 aya alsactl[249382]: /nix/store/kkca6yxi479ji5zirgvkbgas94bgksc3-alsa-utils-1.2.10/sbin/alsactl: load_state:1689: Cannot open /var/lib/alsa/asound.state for reading: No such file or directory
Jul 11 16:07:08 aya alsactl[249382]: Found hardware: "HDA-Intel" "Realtek ALC1220" "HDA:10ec1220,1458a0d5,00100101 HDA:80862818,80860101,00100000" "0x1458" "0xa0d5"
Jul 11 16:07:08 aya alsactl[249382]: Hardware is initialized using a generic method
Jul 11 16:07:08 aya alsactl[249382]: Found hardware: "HDA-Intel" "Nvidia GPU 82 HDMI/DP" "HDA:10de0082,14623607,00100100" "0x1462" "0x3607"
Jul 11 16:07:08 aya alsactl[249382]: Hardware is initialized using a generic method
Jul 11 16:07:08 aya alsactl[249382]: Found hardware: "USB-Audio" "USB Mixer" "USBb58e:9e84" "" ""
Jul 11 16:07:08 aya alsactl[249382]: Hardware is initialized using a generic method
Jul 11 16:07:08 aya systemd[1]: alsa-store.service: Main process exited, code=exited, status=99/n/a
Jul 11 16:07:08 aya systemd[1]: alsa-store.service: Failed with result 'exit-code'.
Jul 11 16:07:08 aya systemd[1]: Failed to start Store Sound Card State.
warning: error(s) occurred while switching to the new configuration
```

I don't know if it's the same issue as I don't have anything about alsa or pipewire or anything even mentioning `sound` in my configuration.nix...

EDIT: Though my sound works. So there's that.
