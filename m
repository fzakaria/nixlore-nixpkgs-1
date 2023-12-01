From: "dpolakovics" <dpolakovics@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: podman and macvlan, can't reach pod
Date: Fri, 01 Dec 2023 14:17:30 +0000
Message-ID: <271453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/271453
X-GitHub-Login: dpolakovics
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Im trying to setup a router with nixos and want to use podman with macvlan to also host some small services.
The pod gets an IP of the kea server on the same Host.
But it isn't reachable and can't reach the network.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Setup router like here https://francis.begyn.be/blog/nixos-home-router
2. Setup podman with macvlan dhcp like here https://github.com/NixOS/nixpkgs/issues/250263
3. Run a pod

### Expected behavior
Pod should be able to reach network and network should be able to reach pod.
Maybe there is an issue with nftables. But a computer connected to a physical switch on lan works.


Thanks for help

### Additional context
podman config:
```
  virtualisation = {
    podman = {
      enable = true;
      dockerCompat = true;
      defaultNetwork.settings = {
        driver = "macvlan";
        network_interface = "lan";
        ipv6_enabled = false;
        internal = false;
        dns_enabled = false;
        ipam_options = {
          driver = "dhcp";
        };
      };
    };
  };

  systemd.sockets."netavark-dhcp-proxy" = {
    description = "Netavark DHCP proxy socket";
    socketConfig = {
      ListenStream = "%t/podman/nv-proxy.sock";
      SocketMode = 0660;
    };
    wantedBy = [ "sockets.target" ];
  };

  systemd.services."netavark-dhcp-proxy" = {
    description = "Netavark DHCP proxy service";
    after = [ "netavark-dhcp-proxy.socket" ];
    requires = [ "netavark-dhcp-proxy.socket" ];
    wantedBy = [ "multi-user.target" "netavark-dhcp-proxy.socket" ];
    path = [ pkgs.netavark ];
    startLimitIntervalSec = 0;

    serviceConfig = {
      Type = "exec";
      ExecStart= "${pkgs.netavark}/bin/netavark dhcp-proxy -a 30";
    };
  };

```
nftable rules
```
        table inet filter {
          chain output {
            type filter hook output priority 100; policy accept;
          }

          chain input {
            type filter hook input priority filter; policy drop;

            # accept any localhost traffic
            iifname lo accept

            # Allow trusted networks to access the router
            iifname {
              "wan", # disable when final
              "lan"
            } counter accept

            # Allow networks to access the dns and dhcp
            iifname {
              "lan",
              "server",
              "smart",
              "multimedia"
            } udp dport { 53, 67, 68 } counter accept
            iifname {
              "lan",
              "server",
              "smart",
              "multimedia"
            } tcp dport { 80, 443, 853 } counter accept

            iifname "wan" ct state { established, related } accept comment "Allow established traffic"
            iifname "wan" icmp type { echo-request, destination-unreachable, time-exceeded } counter accept comment "Allow select ICMP"
            iifname "wan" counter drop comment "Drop all other unsolicited traffic from wan"
          }

          chain forward {
            type filter hook forward priority filter; policy drop;

            # enable flow offloading for better throughput
            # ip protocol { tcp, udp } flow offload @f

            # multimedia airplay
            iifname "multimedia" oifname { "lan" } counter accept

            # lan and vpn to any
            # TODO: disable wan when finished
            iifname { "wan", "lan" } oifname { "lan", "server", "multimedia", "smart" } counter accept

            # Allow trusted network WAN access
            iifname {
              "lan",
              "server",
              "multimedia",
              "smart"
            } oifname {
              "wan",
            } counter accept comment "Allow trusted LAN to WAN"

            # Allow established WAN to return
            iifname {
              "wan",
            } oifname {
              "lan",
              "server",
              "multimedia",
              "smart"
            } ct state { established, related } counter accept comment "Allow established back to LANs"
          }
        }

        table ip nat {
          chain prerouting {
            type nat hook prerouting priority filter; policy accept;
          }

          # Setup NAT masquerading on the ppp0 interface
          chain postrouting {
            type nat hook postrouting priority filter; policy accept;
            oifname { "wan" } masquerade
          }
        }
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/271453
