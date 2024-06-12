From: "buckley310" <buckley310@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/wireless: fix quotes in config path
Date: Wed, 12 Jun 2024 01:49:58 +0000
Message-ID: <319188.c2161932367@nixpkgs.nixlore.dev>
In-Reply-To: <319188@nixpkgs.nixlore.dev>
References: <319188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319188#issuecomment-2161932367
X-GitHub-Login: buckley310
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have not yet run a system with this config, however I have built a system with and without this fix.
```
$ diff /nix/store/ihyvds8kpz8bd7skkyrhcichharw35pw-unit-script-wpa_supplicant-wlan0-start/bin/wpa_supplicant-wlan0-start /nix/store/6al05s7rfx8nz77ydrfz37kk7mpa3av9-unit-script-wpa_supplicant-wlan0-start/bin/wpa_supplicant-wlan0-start
18c18
<   }' "/etc/wpa_supplicant.conf" > ""$RUNTIME_DIRECTORY"/wpa_supplicant.conf"
---
>   }' "/etc/wpa_supplicant.conf" > "$RUNTIME_DIRECTORY"/wpa_supplicant.conf
20c20
<   touch ""$RUNTIME_DIRECTORY"/wpa_supplicant.conf"
---
>   touch "$RUNTIME_DIRECTORY"/wpa_supplicant.conf
```
