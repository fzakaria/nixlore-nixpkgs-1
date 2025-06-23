From: "DavHau" <DavHau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/easytier: init module
Date: Mon, 23 Jun 2025 04:38:41 +0000
Message-ID: <398170.c2994892823@nixpkgs.nixlore.dev>
In-Reply-To: <398170@nixpkgs.nixlore.dev>
References: <398170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398170#issuecomment-2994892823
X-GitHub-Login: DavHau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For anyone who wants to try this out, here is a minimal config (make sure to change the network name and secret).
This module is generic and can simply be imported by all machines to become part of the network. It uses dhcp to automatically assign IP addresses.
```nix
{ lib, ... }:
{
  services.easytier = {
    enable = true;
    instances.default = {
      settings = {
        network_name = "pick_a_name";
        network_secret = "pick_a_secret";
        listeners = [
          "tcp://0.0.0.0:11010"
        ];
        peers = [
          "tcp://public.easytier.cn:11010"
        ];
        dhcp = true;
      };
    };
  };

  networking.firewall.allowedTCPPorts = [
    11010
    11011
  ];
  networking.firewall.allowedUDPPorts = [
    11010
    11011
  ];
}

```
