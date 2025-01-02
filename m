From: "antifuchs" <antifuchs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Kea doesn't provide the client an IP if networkd is enabled
Date: Thu, 02 Jan 2025 14:20:46 +0000
Message-ID: <331630.c2567848472@nixpkgs.nixlore.dev>
In-Reply-To: <331630@nixpkgs.nixlore.dev>
References: <331630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/331630#issuecomment-2567848472
X-GitHub-Login: antifuchs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe my system is affected by the same issue, and I may have a clue as to the root cause: systemd-networkd on this system listens on `0.0.0.0:67`/udp on all the interfaces that are configured with `systemd.network` files, which prevents kea from listening on them, at least that's what the kea logs say:

```console
Jan 02 09:18:38 leigh kea-dhcp4[226800]: 2025-01-02 09:18:38.099 INFO  [kea-dhcp4.dhcpsrv/226800.139845288113344] DHCPSRV_MEMFILE_DB opening memory file lease database: lfc-interval=1800 name=/var/lib/kea/dhcp4.leases persist=true type=memfile universe=4
Jan 02 09:18:38 leigh kea-dhcp4[226800]: 2025-01-02 09:18:38.100 INFO  [kea-dhcp4.dhcpsrv/226800.139845288113344] DHCPSRV_MEMFILE_LEASE_FILE_LOAD loading leases from file /var/lib/kea/dhcp4.leases.2
Jan 02 09:18:38 leigh kea-dhcp4[226800]: 2025-01-02 09:18:38.101 INFO  [kea-dhcp4.dhcpsrv/226800.139845288113344] DHCPSRV_MEMFILE_LEASE_FILE_LOAD loading leases from file /var/lib/kea/dhcp4.leases
Jan 02 09:18:38 leigh kea-dhcp4[226800]: 2025-01-02 09:18:38.101 INFO  [kea-dhcp4.dhcpsrv/226800.139845288113344] DHCPSRV_MEMFILE_EXTRACT_EXTENDED_INFO4 extracting extended info saw 0 leases, extended info sanity checks modified 0 / updated 0 leases and 0 leases have relay or remote id
Jan 02 09:18:38 leigh kea-dhcp4[226800]: 2025-01-02 09:18:38.102 INFO  [kea-dhcp4.dhcpsrv/226800.139845288113344] DHCPSRV_MEMFILE_LFC_SETUP setting up the Lease File Cleanup interval to 1800 sec
Jan 02 09:18:38 leigh kea-dhcp4[226800]: 2025-01-02 09:18:38.104 WARN  [kea-dhcp4.dhcpsrv/226800.139845288113344] DHCPSRV_OPEN_SOCKET_FAIL failed to open socket: Failed to open socket on interface printers, reason: failed to bind fallback socket to address 10.0.25.1, port 67, reason: Address already in use - is another DHCP server running?
Jan 02 09:18:38 leigh kea-dhcp4[226800]: 2025-01-02 09:18:38.104 WARN  [kea-dhcp4.dhcpsrv/226800.139845288113344] DHCPSRV_OPEN_SOCKET_FAIL failed to open socket: Failed to open socket on interface guests, reason: failed to bind fallback socket to address 10.6.67.1, port 67, reason: Address already in use - is another DHCP server running?
```

The thing is, these interfaces (`guests` and `printers`) do not have systemd-networkd configured as a dhcp server, here's the printers link and network definition files:

```console
:;    networkctl status printers
● 11: printers
                   Link File: /nix/store/3abwqv1a1bdycmgaydzfw3a0qzxwk8am-systemd-256.8/lib/systemd/network/99-default.link
                Network File: /etc/systemd/network/30-printers.network
                       State: routable (configured)
                Online state: online
                        Type: vlan
                        Kind: vlan
                      Driver: 802.1Q VLAN Support
            Hardware Address: ac:1f:6b:b4:95:d1 (Super Micro Computer, Inc.)
                         MTU: 1500 (max: 65535)
                       QDisc: noqueue
IPv6 Address Generation Mode: eui64
                     VLan Id: 25
    Number of Queues (Tx/Rx): 1/1
            Auto negotiation: yes
                       Speed: 1Gbps
                      Duplex: full
                        Port: tp
                     Address: 10.0.25.1
                              fe80::ae1f:6bff:feb4:95d1
           Activation Policy: up
         Required For Online: yes
          DHCPv6 Client DUID: DUID-EN/Vendor:0000ab11636007650b429996

Jan 01 21:47:33 leigh systemd-networkd-wait-online[1808]: printers: Failed to get setup state, ignoring: No such file or directory
Jan 01 21:47:33 leigh systemd-networkd-wait-online[1808]: printers: Failed to update link state, ignoring: No such file or directory
Jan 01 21:47:33 leigh systemd-networkd[1474]: printers: netdev ready
Jan 01 21:47:33 leigh systemd-networkd[1474]: printers: Configuring with /etc/systemd/network/30-printers.network.
Jan 01 21:47:33 leigh systemd-networkd[1474]: printers: Link UP
Jan 01 21:47:36 leigh systemd-networkd[1474]: printers: Gained carrier
Jan 01 21:47:37 leigh systemd-networkd[1474]: printers: Gained IPv6LL
Jan 01 21:47:37 leigh systemd-networkd[1474]: printers: Lost carrier
Jan 01 21:47:40 leigh systemd-networkd[1474]: printers: Gained carrier
Jan 01 21:47:40 leigh systemd-networkd-wait-online[1808]: printers: link is configured by networkd and online.
:;    cat /etc/systemd/network/30-printers.network
[Match]
Name=printers

[Network]
DHCPServer=false
Address=10.0.25.1/24
```

But here's networkd listening on 11 interfaces (the same eleven that are configured):
```console
:;    sudo netstat -tulpen | grep 0.0.0.0:67
udp        0      0 0.0.0.0:67              0.0.0.0:*                           152        11346      1474/systemd-networ
udp        0      0 0.0.0.0:67              0.0.0.0:*                           152        11340      1474/systemd-networ
udp        0      0 0.0.0.0:67              0.0.0.0:*                           152        11336      1474/systemd-networ
udp        0      0 0.0.0.0:67              0.0.0.0:*                           152        11332      1474/systemd-networ
udp        0      0 0.0.0.0:67              0.0.0.0:*                           152        11328      1474/systemd-networ
udp        0      0 0.0.0.0:67              0.0.0.0:*                           152        11322      1474/systemd-networ
udp        0      0 0.0.0.0:67              0.0.0.0:*                           152        9889       1474/systemd-networ
udp        0      0 0.0.0.0:67              0.0.0.0:*                           152        9885       1474/systemd-networ
udp        0      0 0.0.0.0:67              0.0.0.0:*                           152        9881       1474/systemd-networ
udp        0      0 0.0.0.0:67              0.0.0.0:*                           152        9877       1474/systemd-networ
udp        0      0 0.0.0.0:67              0.0.0.0:*                           152        9872       1474/systemd-networ
```
