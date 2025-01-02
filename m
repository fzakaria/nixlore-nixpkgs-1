From: "nagisa" <nagisa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/wpa_supplicant: finetune service dependencies
Date: Thu, 02 Jan 2025 14:00:41 +0000
Message-ID: <366953.c2567819733@nixpkgs.nixlore.dev>
In-Reply-To: <366953@nixpkgs.nixlore.dev>
References: <366953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366953#issuecomment-2567819733
X-GitHub-Login: nagisa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Note that you don't need to specify the interface: leaving it empty the service start script will wait for the first to appear and start the service with that one.

Except in my case I do need multiple `wpa_supplicant`s as I'm connecting to different(ly configured) access points. Having a single `wpa_supplicant` connect to the same AP over multiple NICs is not particularly useful :)

> Did you check that wpa_supplicant is actually started when plugging in the device? This is a problem for networking.interfaces too (configuring an interface that doesn't necessarily exists at boot, https://github.com/NixOS/nixpkgs/pull/360092) and the only way I've found was to write a udev rule or override the generated device unit.

I have checked that this works as epxected, yes. Well, I'll admit that I am not actually using nixpkgs with this PR proper. Instead I have these service overrides in my config to simulate the effect of applying this PR:

```nix
{ lib, ... }: {
    networking.wireless = {
        enable = true;
        interfaces = [ "wlu1i2" "wlu1" ];
    };

    systemd.services.wpa_supplicant-wlu1i2 = {
        requires = lib.mkForce [];
        wantedBy = lib.mkForce [];
        bindsTo = [ "sys-subsystem-net-devices-wlu1i2.device" ];
        upheldBy = [ "sys-subsystem-net-devices-wlu1i2.device" ];
        serviceConfig.BindPaths = [ "/etc/wpa_supplicant_wlu1i2.conf:/etc/wpa_supplicant.conf" ];
    };
    systemd.services.wpa_supplicant-wlu1 = {
        requires = lib.mkForce [];
        wantedBy = lib.mkForce [];
        bindsTo = [ "sys-subsystem-net-devices-wlu1.device" ];
        upheldBy = [ "sys-subsystem-net-devices-wlu1.device" ];
        serviceConfig.BindPaths = [ "/etc/wpa_supplicant_wlu1.conf:/etc/wpa_supplicant.conf" ];
    };
}
```

With these in place if I boot the system without the antenna plugged in -- it doesn't hang waiting for the antenna anymore. Plugging the usb thingy in immediately starts the associated supplicant. Unplugging it similarly stops it pretty much right away. Booting with the antenna plugged in starts the wpa_supplicant during boot (right after the device gets configured.)

I don't have a solution for the generic "any interface(s)" mode of operation, unfortunately. it would need a unit that would represent this specific scenario (of there being at least one interface setup) to depend on. So it will have to be a special case from the "interfaces specified" mode. And I don't know how to make it block `network.target` conditionally, like what's done in `networking.interfaces`.
