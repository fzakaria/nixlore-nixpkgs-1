From: "tavimori" <tavimori@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ModemManager.service does not start automatically by enabling the service
Date: Tue, 02 Jan 2024 14:39:05 +0000
Message-ID: <270809.c1874107535@nixpkgs.nixlore.dev>
In-Reply-To: <270809@nixpkgs.nixlore.dev>
References: <270809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/270809#issuecomment-1874107535
X-GitHub-Login: tavimori
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found that in my case, the `ModemManager` fails to execute the fcc-unlock-script because the unlock script of `105b:e0ab` device uses qmi interfaces and require PATH of libqmi to be added to the service. 

The following service config works in my setup:

```
  systemd.services.ModemManager = {
    enable = lib.mkForce true;
    path = [ pkgs.libqmi ]; # required by fcc-unlock-script of 105b:e0ab
    wantedBy = [ "multi-user.target" "network.target" ];
  };
```
