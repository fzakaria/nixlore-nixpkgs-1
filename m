From: "mvnetbiz" <mvnetbiz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add a way to add/modify devices in libratbag
Date: Thu, 18 Jun 2026 12:53:03 +0000
Message-ID: <309453.c4742116082@nixpkgs.nixlore.dev>
In-Reply-To: <309453@nixpkgs.nixlore.dev>
References: <309453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/309453#issuecomment-4742116082
X-GitHub-Login: mvnetbiz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like the daemon data prefix defaults to its own nix store path, so my previous config example was incomplete.
I think the following should work. I can add an option to the module to create a merged directory, this way it won't require `environment.pathsToLink` if you don't already have it.

```
environment.pathsToLink = [ "/share" ]; # if you have a desktop environment enabled, this is probably set already

systemd.services.ratbagd = {
  environment.LIBRATBAG_DATA_DIR = "/run/current-system/sw/share/libratbag";


  serviceConfig.ExecStart = [  # optional for debugging
    ""
    "${config.services.ratbagd.package}/sbin/ratbagd --verbose=raw"
  ];
};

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
