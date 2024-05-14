From: "mvnetbiz" <mvnetbiz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add a way to add/modify devices in libratbag
Date: Tue, 14 May 2024 20:34:49 +0000
Message-ID: <309453.c2111094967@nixpkgs.nixlore.dev>
In-Reply-To: <309453@nixpkgs.nixlore.dev>
References: <309453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/309453#issuecomment-2111094967
X-GitHub-Login: mvnetbiz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you try this in your config?

```nix
  services.ratbagd.enable = true;

  environment.systemPackages = [
    (pkgs.writeTextDir "share/libratbag/logitech-g102-g203.device" ''
      # G102, G103 and G203 (USB)
      [Device]
      Name=Logitech Gaming Mouse G102/G103/G203
      DeviceMatch=usb:046d:c084;usb:046d:c092;usb:046d:c09d
      Driver=hidpp20
      LedTypes=logo;side;
    '')
  ];


```
