From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/netbird: add iptables/nftables package to path
Date: Fri, 27 Dec 2024 20:11:18 +0000
Message-ID: <363949.c2564001497@nixpkgs.nixlore.dev>
In-Reply-To: <363949@nixpkgs.nixlore.dev>
References: <363949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363949#issuecomment-2564001497
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Try this:
```nix
  services.netbird.enable = true;

  systemd.services.netbird-wt0.path = [ config.networking.firewall.package ];

  networking.firewall.checkReversePath = "loose";
```
