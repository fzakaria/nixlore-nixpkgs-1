From: "andrevmatos" <andrevmatos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/wireplumber: fix systemwide bluetooth integration
Date: Thu, 21 Mar 2024 23:48:30 +0000
Message-ID: <297806.c2014059176@nixpkgs.nixlore.dev>
In-Reply-To: <297806@nixpkgs.nixlore.dev>
References: <297806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297806#issuecomment-2014059176
X-GitHub-Login: andrevmatos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Meanwhile (for whoever may care), I've fixed it in my system like this:
```nix
services.pipewire.wireplumber.configPackages = [
  (pkgs.writeTextDir "share/wireplumber/wireplumber.conf.d/59-systemwide-bluetooth.conf" ''
    wireplumber.profiles = {
      main = {
        monitor.bluez.seat-monitoring = disabled
      }
    }
  '')
];
```
