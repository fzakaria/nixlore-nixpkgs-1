From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/62] nixos/dhcpcd: harden and run as unprivileged user
Date: Sat, 01 Jun 2024 21:51:50 +0000
Message-ID: <276919.c2143603436@nixpkgs.nixlore.dev>
In-Reply-To: <276919@nixpkgs.nixlore.dev>
References: <276919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276919#issuecomment-2143603436
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

NetworkManager defaults to its own internal dhcp client, but does expose a config option to instead use dhcpcd. in nixos, that's:
```nix
networking.networkmanager.dhcp = "dhcpcd";
```
https://github.com/NixOS/nixpkgs/blob/e1c84c556c9f8e1983508f26198fc358a3f4ed50/nixos/modules/services/networking/networkmanager.nix#L225-L231
