From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/radicle: init services
Date: Tue, 04 Jun 2024 20:30:16 +0000
Message-ID: <314440.c2148365788@nixpkgs.nixlore.dev>
In-Reply-To: <314440@nixpkgs.nixlore.dev>
References: <314440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314440#issuecomment-2148365788
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@spacefrogg, thanks, I wrongly thought that the NID (unknown at build time) was necessary in the `node.externalAddresses`. This setting is now initialized with a `mkDefault` when `services.radicle.httpd.enable == true` and `services.radicle.httpd.nginx != null`:
```nix
services.radicle.settings.node.externalAddresses = mkDefault [
  "${cfg.httpd.nginx.serverName}:${toString cfg.node.listenPort}"
];
```
I've not made `node.externalAddresses` read-only though because I don't understand the need for that.

The change from the previous iteration is big only because I've also grouped the `mkIf` guards to structure the module better, which helped me to spot that `services.radicle.httpd.enable` was not honored previously.
