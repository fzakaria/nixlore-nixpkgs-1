From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nftables firewall blocks requests to dnsmasq DHCP
Date: Mon, 13 Apr 2026 05:55:37 +0000
Message-ID: <263359.c4234159936@nixpkgs.nixlore.dev>
In-Reply-To: <263359@nixpkgs.nixlore.dev>
References: <263359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/263359#issuecomment-4234159936
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm still seeing this happen, like this:

```
dhcpcd[PID]: eno1: sending REQUEST (xid 0xbb961c6e), next in 64.7 seconds
dhcpcd[PID]: eno1: sending REQUEST (xid 0xbb961c6e), next in 64.5 seconds
dhcpcd[PID]: eno1: sending REQUEST (xid 0xbb961c6e), next in 63.8 seconds
dhcpcd[PID]: eno1: Router Advertisement from IPv6_gateway
dhcpcd[PID]: eno1: adding address IPv6_addr/64
dhcpcd[PID]: eno1: pltime 2132 seconds, vltime 4832 seconds
dhcpcd[PID]: eno1: adding address IPv6_addr/64
dhcpcd[PID]: eno1: pltime 2132 seconds, vltime 4832 seconds
dhcpcd[PID]: eno1: executing: /nix/store/czpbvmzbqm97d78l2sbc9cjrc5rb3zgj-dhcpcd-10.3.1/libexec/dhcpcd-run-hooks ROUTERADVERT
dhcpcd[PID]: eno1: sending REQUEST (xid 0xbb961c6e), next in 63.1 seconds
dhcpcd[PID]: eno1: failed to renew DHCP, rebinding
dhcpcd[PID]: eno1: expire in 5400 seconds
dhcpcd[PID]: eno1: sending REQUEST (xid 0xbb961c6e), next in 3.7 seconds
dhcpcd[PID]: eno1: acknowledged 192.168.1.108 from 192.168.1.1
dhcpcd[PID]: eno1: leased 192.168.1.108 for 43200 seconds
```

I only have 1 interface on this machine (and wireguard, but it is not connected to any internet gateway). So the packet must be coming in and out from the same interface (would not expect reverse path filtering).

nftables is enabled, with:

```
  networking.nftables = {
    enable = true;
    # Hmmpf, stateVersion...
    flushRuleset = false;
  };
  networking.firewall = {
    enable = true;
    logRefusedPackets = true;
    logRefusedConnections = true;
    logRefusedUnicastsOnly = false;
    logReversePathDrops = true;
    rejectPackets = true;
    checkReversePath = true;
  };
```

The firewall log shows:

```
kernel: refused packet: IN=eno1 OUT= MAC=CENSORED SRC=192.168.1.1 DST=192.168.1.108 LEN=331 TOS=0x00 PREC=0xC0 TTL=64 ID=15242 PROTO=UDP SPT=67 DPT=68 LEN=311 
kernel: refused packet: IN=eno1 OUT= MAC=CENSORED SRC=192.168.1.1 DST=192.168.1.108 LEN=331 TOS=0x00 PREC=0xC0 TTL=64 ID=18098 PROTO=UDP SPT=67 DPT=68 LEN=311 
kernel: refused packet: IN=eno1 OUT= MAC=CENSORED SRC=192.168.1.1 DST=192.168.1.108 LEN=331 TOS=0x00 PREC=0xC0 TTL=64 ID=21365 PROTO=UDP SPT=67 DPT=68 LEN=311 
kernel: refused packet: IN=eno1 OUT= MAC=CENSORED SRC=192.168.1.1 DST=192.168.1.108 LEN=331 TOS=0x00 PREC=0xC0 TTL=64 ID=25608 PROTO=UDP SPT=67 DPT=68 LEN=311 
kernel: refused packet: IN=eno1 OUT= MAC=CENSORED SRC=192.168.1.1 DST=192.168.1.108 LEN=331 TOS=0x00 PREC=0xC0 TTL=64 ID=31424 PROTO=UDP SPT=67 DPT=68 LEN=311 
kernel: refused packet: IN=eno1 OUT= MAC=CENSORED SRC=192.168.1.1 DST=192.168.1.108 LEN=331 TOS=0x00 PREC=0xC0 TTL=64 ID=33675 PROTO=UDP SPT=67 DPT=68 LEN=311 
kernel: refused packet: IN=eno1 OUT= MAC=CENSORED SRC=192.168.1.1 DST=192.168.1.108 LEN=331 TOS=0x00 PREC=0xC0 TTL=64 ID=35076 PROTO=UDP SPT=67 DPT=68 LEN=311 
kernel: refused packet: IN=eno1 OUT= MAC=CENSORED SRC=192.168.1.1 DST=192.168.1.108 LEN=331 TOS=0x00 PREC=0xC0 TTL=64 ID=39049 PROTO=UDP SPT=67 DPT=68 LEN=311 
kernel: refused packet: IN=eno1 OUT= MAC=CENSORED SRC=192.168.1.1 DST=192.168.1.108 LEN=331 TOS=0x00 PREC=0xC0 TTL=64 ID=39526 PROTO=UDP SPT=67 DPT=68 LEN=311 
```

I don't really have a clue what's going wrong. Ultimately it works, but it doesn't seem completely happy. After the 'failed to renew DHCP, rebinding', it does get through and seems to work fine. But why?

Will try to make a packet capture during the next day to see what the difference is between when it works and when it doesn't, but the firewall configuration is still not completely comprehensible for me.

Edit: after checking the packet capture, it seems to be possibly related to have both a static and a dynamic IPv4 address on the same interface. Somehow the firewall is unhappy with this.
