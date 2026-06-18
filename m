From: "mvnetbiz" <mvnetbiz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add a way to add/modify devices in libratbag
Date: Thu, 18 Jun 2026 15:17:04 +0000
Message-ID: <309453.c4743429624@nixpkgs.nixlore.dev>
In-Reply-To: <309453@nixpkgs.nixlore.dev>
References: <309453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/309453#issuecomment-4743429624
X-GitHub-Login: mvnetbiz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Introduced an `extraDevices` option. https://github.com/NixOS/nixpkgs/pull/533006

With this module update you can add a new device as follow:

```nix
{
  services.ratbagd = {
    enable = true;
    verbose = "debug";
    extraDevices = {
      logitech-g102-g203 = ''
        # G102, G103 and G203 (USB)
        [Device]
        Name=Logitech Gaming Mouse G102/G103/G203
        DeviceMatch=usb:046d:c084;usb:046d:c092;usb:046d:c09d
        Driver=hidpp20
        LedTypes=logo;side;
      '';
    };
  };
}
```

The `verbose` option is also new.
