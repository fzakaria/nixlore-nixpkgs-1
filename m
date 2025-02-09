From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-container: add support for --private-users
Date: Sun, 09 Feb 2025 21:22:27 +0000
Message-ID: <362210.c2646606791@nixpkgs.nixlore.dev>
In-Reply-To: <362210@nixpkgs.nixlore.dev>
References: <362210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362210#issuecomment-2646606791
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @felbinger could you provide a script/config to reproduce the issue?

I'm using ifstate.nix to create network namespaces declarative. It should be possible to simply create the network namespace, without assigning interfaces and ip addresses (because systemd-nspawnd is unable to access the netns properly): `ip netns add example`

```nix
{
  networking.ifstate.settings = {
    namespaces.container-example = {
      interfaces = [
        {
          name = "eth0";
          addresses = [
            "172.16.0.0/32"
            "fd00::/128"
          ];
          link = {
            state = "up";
            kind = "veth";
            peer = "veth0";
            peer_netns = null;
            address = "aa:bb:cc:dd:ee:ff";
          };
        }
      ];
      routing.routes = [
        {
          to = "0.0.0.0/0";
          dev = "eth0";
          via = "fe80::1";
        }
        {
          to = "::/0";
          dev = "eth0";
          via = "fe80::1";
        }
      ];
    };
    interfaces = [
      {
        name = "veth0";
        addresses = [
          "fe80::1/64"
        ];
        link = {
          state = "up";
          kind = "veth0";
          peer = "eth0";
          peer_netns = "container-example";
        };
      }
    ];
    routing.routes = [
      {
        to = "172.16.0.0/32";
        via = "fe80::a8bb:ccff:fedd:eeff";
        dev = "veth0";
      }
      {
        to = "fd00::/128";
        via = "fe80::a8bb:ccff:fedd:eeff";
        dev = "veth0";
      }
    ];
  };

  containers.example = {
    networkNamespace = "example";
    autoStart = true;
    ephemeral = true;
    config = {
      services.logrotate.enable = false;
      system.stateVersion = "24.05";
    };
  };
}
```
