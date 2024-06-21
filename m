From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/radicle: init services
Date: Fri, 21 Jun 2024 14:40:20 +0000
Message-ID: <314440.c2182884615@nixpkgs.nixlore.dev>
In-Reply-To: <314440@nixpkgs.nixlore.dev>
References: <314440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314440#issuecomment-2182884615
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One thing I noticed is that I had to set `services.radicle.httpd.nginx = mkForce null;` Otherwise I do get 
```
error: The option `services.radicle.httpd.nginx` is defined both null and not null in [... this config file] and /nix/store/n20947dgf9ff0qp8rv99756qr3ii411y-source/nixos/modules/services/misc/radicle.nix
```
when I don't use `mkForce`.
I haven't found the reason, yet, because the default should be `null` from the module in this pr.

For reference, this is my config:
``` nix
services.radicle = {
        enable = true;
        # encrypted with systemd-creds on hel
        privateKeyFile = "radicle:${./radicle_hel.key}";
        publicKeyFile = ./hel.pub;
        settings = {
          node.alias = "gador";
          node.openFirewall = true;
        };
        httpd = {
          nginx = mkForce null;
          enable = true;
          listenAddress = "127.0.0.1";
          listenPort = 8445;
        };
      };
```

nginx is running and configured for a bunch of different vhosts on this server.
