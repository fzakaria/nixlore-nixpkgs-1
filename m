From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/hostapd: remove managementFrameProtection in favour of clearer default
Date: Fri, 17 Nov 2023 12:05:44 +0000
Message-ID: <263138.c1816275022@nixpkgs.nixlore.dev>
In-Reply-To: <263138@nixpkgs.nixlore.dev>
References: <263138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263138#issuecomment-1816275022
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@gauravjuvekar , separately to checking whether using `<nixos-hardware/raspberry-pi/4>` fixes this, could you also try:
```
boot.extraModprobeConfig = "options brcmfmac feature_disable=0x82000";
```
This proposed workaround comes from https://github.com/RPi-Distro/firmware-nonfree/issues/34#issue-1523890517 .
