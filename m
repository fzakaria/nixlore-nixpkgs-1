From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/samba-wsdd: openFirewall option does not allow multicast traffic
Date: Tue, 07 May 2024 19:04:57 +0000
Message-ID: <309910.c2099116056@nixpkgs.nixlore.dev>
In-Reply-To: <309910@nixpkgs.nixlore.dev>
References: <309910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/309910#issuecomment-2099116056
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Working this variant?:
```
networking.firewall.extraCommands = ''
  iptables -s 239.255.255.250 -j nixos-fw-accept
'';
```
Information from https://github.com/christgau/wsdd#firewall-setup
