From: "shuritch" <shuritch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] iio-hyprland: init at 0-unstable-2024-07-24; nixos/iio-hyprland: init module
Date: Thu, 03 Oct 2024 23:13:24 +0000
Message-ID: <296607.c2392492700@nixpkgs.nixlore.dev>
In-Reply-To: <296607@nixpkgs.nixlore.dev>
References: <296607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296607#issuecomment-2392492700
X-GitHub-Login: shuritch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Shouldn't it be run as a service? I didn't test it, but with quick look it looks broken. Enable option doesn't execute package it self on boot. It looks like user need to do it manualy...

```nix
{ 
  systemd.services.gyro-hyprland = {
    enable = true;
    name = "gyro-hyprland.service";
    path = with pkgs; [ (lib.getExe' hyprland "hyprctl") ];
    description = "Enables gyro-hyprland";
    wantedBy = [ "graphical.target" ];
    after = [ "graphical.target" ];
    script = "${pkgs.gyro-hyprland}/bin/gyro-hyprland";
    serviceConfig = { Type = "oneshot"; };
  };
}
```
