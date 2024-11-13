From: "haras-unicorn" <haras-unicorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: swayosd: New version isn't backwards compatible and doesn't work out of the box
Date: Wed, 13 Nov 2024 19:40:10 +0000
Message-ID: <280041.c2474583192@nixpkgs.nixlore.dev>
In-Reply-To: <280041@nixpkgs.nixlore.dev>
References: <280041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/280041#issuecomment-2474583192
X-GitHub-Login: haras-unicorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For anyone running into this issue - for me the fix was adding this in my nixos configuration

```nix
    environment.systemPackages = [ pkgs.swayosd ];
    services.udev.packages = [ pkgs.swayosd ];

    systemd.services.swayosd-libinput-backend = {
      description = "SwayOSD LibInput backend for listening to certain keys like CapsLock, ScrollLock, VolumeUp, etc.";
      documentation = [ "https://github.com/ErikReider/SwayOSD" ];
      wantedBy = [ "graphical.target" ];
      partOf = [ "graphical.target" ];
      after = [ "graphical.target" ];

      serviceConfig = {
        Type = "dbus";
        BusName = "org.erikreider.swayosd";
        ExecStart = "${pkgs.swayosd}/bin/swayosd-libinput-backend";
        Restart = "on-failure";
      };
    };
```

now im getting nice ui about caps lock num lock and all the various locks on my screen :)

i found this file in the result of the swayosd package - maybe there should be a nixos module for swayosd-libinput-backend service?
