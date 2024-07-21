From: "TRPB" <TRPB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Option to allow containers to bind to specific interfaces
Date: Sun, 21 Jul 2024 14:20:19 +0000
Message-ID: <328812.c2241627995@nixpkgs.nixlore.dev>
In-Reply-To: <328812@nixpkgs.nixlore.dev>
References: <328812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328812#issuecomment-2241627995
X-GitHub-Login: TRPB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

edit: Ignore below, I think there's a bug in how it works. There is a `loopbackIps` option:

```
    forwardPorts = [
      {
        sourcePort = 80;
        proto = "tcp";
        destination = "192.168.100.11:80";
        loopbackIPs = [ "127.0.0.1" "192.168.2.204" ];
      }
    ];
```

But it doesn't work unless nftables is enabled. There's a bug somewhere in `nixos/modules/services/networking/nat-nftables.nix` it looks like it is just missing masquerading. I'll see if I can fix it and open a separate PR.






~~I've managed to get that working with nftables. This was super unclear and I don't know enough about it to understand the security implications (or lack thereof) from doing it this way:~~


```
  networking.nat = {
    enable = true;
    internalInterfaces = [ "lo" "eno2" ];
    externalInterface = "eno2";
    forwardPorts = [
      {
        sourcePort = 80;
        proto = "tcp";
        destination = "192.168.100.11:80";
      }
    ];
  };

  networking.nftables = {
    enable = true;
    ruleset = ''
        table ip nat {
          # Needed for external connections connecting inbound on eno2
          chain PREROUTING {
            type nat hook prerouting priority dstnat; policy accept;
            iifname "eno2" tcp dport 80 dnat to 192.168.100.11:80
          }
          
          # The following are both needed for internal connections on 127.0.0.1:port
          chain POSTROUTING {
            type nat hook postrouting priority srcnat; policy accept;
            fib saddr type local counter masquerade
          }

          chain OUTPUT {
              type nat hook output priority dstnat; policy accept;
              ip daddr 127.0.0.1 tcp dport 80 counter dnat to 192.168.100.11:80
            }
        }
    '';
  };
```

[source](https://realtechtalk.com/iptables_how_to_forward_localhost_port_to_remote_public_IP-1788-articles)

So my questions are:

1. Why doesn't `networking.nat` set these up automatically? Without manually configuring prerouting nftables, no external connections are possible which seems to make the `networking.nat` option rather useless on its own. The [wiki page here ](https://nixos.wiki/wiki/Networking) demonstrates the same thing. The output chain is required if I want to connect via `127.0.0.1` or the en02's ip from the local machine. 
2. I'd like to automatically configure `networking.nat` based on `containers..forwardPorts`. Would that be accepted in a PR? My example with `conainers..forwardPorts.interfaces` would be used.
3. If my machine has two interfaces with two public IPs, I don't see how it's possible to use `networking.nat` to run, for example, different web servers on each of the two interfaces because port forwarding is applied to `networking.nat.externalInterface`. Defining different port forwarding rules for each interface doesn't seem to be an option unless I'm missing something. Wouldn't we need `networking.nat.eth0.forwardPorts = []` for that?
