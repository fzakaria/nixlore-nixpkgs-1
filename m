From: "vendion" <vendion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: protonvpn-gui: issues connecting to VPN regardless of protocal.
Date: Wed, 16 Jul 2025 12:17:37 +0000
Message-ID: <425431.c3078319498@nixpkgs.nixlore.dev>
In-Reply-To: <425431@nixpkgs.nixlore.dev>
References: <425431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/425431#issuecomment-3078319498
X-GitHub-Login: vendion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sure as far as my settings in ProtonVPN goes:

```
Features:
  - NetShield: Off
  - Kill switch: Off
  - Port forwarding: On
Connection:
  - Protocol: OpenVPN UDP (TCP gives the same error, and Wireguard doesn't route 
traffic)
  - VPN Accelerator: On
  - Moderate NAT: On
  - IPv6: On
  - Custom DNS servers: Off
General:
  - Auto connect: Off
  - Start app minimized: On
  - Pinned tray connections: US,BR
  - Share anonymous crash reports: On
```

Here is my nix config for this host https://git.sr.ht/~vendion/vendionOS/tree/master/item/hosts/nixos/vili/default.nix

As for my connection information hopefully this helps

```
wlan0: connected to Bill Nye The WiFi Guy
        "Intel 8260"
        wifi (iwlwifi), B8:8A:60:E2:70:8E, hw, mtu 1500
        ip4 default
        inet4 192.168.86.29/24
        route4 192.168.86.0/24 metric 600
        route4 default via 192.168.86.1 metric 600
        inet6 fe80::bbea:4fd7:be8d:77c/64
        route6 fe80::/64 metric 1024

lo: connected (externally) to lo
        "lo"
        loopback (unknown), 00:00:00:00:00:00, sw, mtu 65536
        inet4 127.0.0.1/8
        inet6 ::1/128

/net/connman/iwd/0: disconnected
        "/net/connman/iwd/0"
        wifi-p2p, hw

enp0s31f6: unavailable
        "Intel I219-LM"
        ethernet (e1000e), C8:5B:76:34:56:39, hw, mtu 1500

DNS configuration:
        servers: 192.168.86.1
        domains: lan
        interface: wlan0

Use "nmcli device show" to get complete information about known devices and
"nmcli connection show" to get an overview on active connection profiles.
```
