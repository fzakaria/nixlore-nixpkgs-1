From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-generate-config: generate networkd profiles; networking: disable useDHCP by default
Date: Sat, 08 Jun 2024 19:05:48 +0000
Message-ID: <287105.c2156143245@nixpkgs.nixlore.dev>
In-Reply-To: <287105@nixpkgs.nixlore.dev>
References: <287105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287105#issuecomment-2156143245
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we should just exactly ship the contents of

https://github.com/systemd/systemd/blob/main/network/80-wifi-station.network.example

and https://github.com/systemd/systemd/blob/main/network/89-ethernet.network.example ?

Scripted networking definitely also picked up dhcpv6 leases by default for example (We rely on this in our AWS images)   so we should probably just use `DHCP=yes`  like upstream does.
