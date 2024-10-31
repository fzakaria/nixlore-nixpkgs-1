From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] network: Fix cycle dependency causing race of netdev and address configuration
Date: Thu, 31 Oct 2024 13:05:14 +0000
Message-ID: <352523.c2449798133@nixpkgs.nixlore.dev>
In-Reply-To: <352523@nixpkgs.nixlore.dev>
References: <352523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352523#issuecomment-2449798133
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I've seen this issue in my router with this device (custom code, but copied from this module):
```nix
  systemd.services."wan4-netdev" =
    { description = "4in6 tunnel interface";
      after    = [ "network-pre.target" ];
      wantedBy = [ "network-setup.service" ];
      partOf = [ "network-setup.service" ];
      before = [ "network-setup.service" ];
      serviceConfig.Type = "oneshot";
      serviceConfig.RemainAfterExit = true;
      path = [ pkgs.iproute2 ];
      script = ''
        # set up the tunnel
        ip link show dev wan4 >/dev/null 2>&1 && ip tunnel del dev wan4
        ip tunnel add name wan4 mode ipip6 encaplimit none \
          remote ${tunnelRemote} local ${tunnelLocal}
        ip link set dev wan4 up
        ip route add default dev wan4
      '';
      postStop = "ip tunnel del wan4 || true";
    };

```
I'll try removing the PartOf and investigate a bit. Thank you!
