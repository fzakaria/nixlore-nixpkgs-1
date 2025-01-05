From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/wpa_supplicant: finetune service dependencies
Date: Sun, 05 Jan 2025 11:29:34 +0000
Message-ID: <366953.c2571592750@nixpkgs.nixlore.dev>
In-Reply-To: <366953@nixpkgs.nixlore.dev>
References: <366953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366953#issuecomment-2571592750
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested on my machine with
```
  systemd.services."wpa_supplicant-wlan0" =
    { after = lib.mkForce ["sys-subsystem-net-devices-wlan0.device"];
      bindsTo = lib.mkForce ["sys-subsystem-net-devices-wlan0.device"];
      upheldBy = lib.mkForce ["sys-subsystem-net-devices-wlan0.device"];
      stopIfChanged = false;
    };
```
and it seems to be working. The unit is stopped if I unload the driver kernel module, and started immediatly if I load it back. The big problem is that it's now impossible to stop wpa_supplicant: if you do `systemctl stop wpa_supplicant-wlan0` it will be restarted immediately. Besides being quite inconvenient, this will probably mess with `nixos-rebuild`.
