From: "TRPB" <TRPB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/nat: Match iptables behavior with nftables, add externalIP check
Date: Tue, 23 Jul 2024 22:27:51 +0000
Message-ID: <277016.c2246415278@nixpkgs.nixlore.dev>
In-Reply-To: <277016@nixpkgs.nixlore.dev>
References: <277016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277016#issuecomment-2246415278
X-GitHub-Login: TRPB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Following the discussion in #328812 I have some general comments on the design/implementation of the NAT module in regards to port forwarding. Please point me to the appropriate location if this isn't the right place for this discussion.

1. If loopbackIps contains `127.0.0.1` then it should add port forwarding to localhost. This already works with nftables and  it can be done via:

```php

iptables -t nat -A OUTPUT -m addrtype --src-type LOCAL --dst-type LOCAL -p tcp --dport {PORT} -j DNAT --to-destination {DESTINATION}

iptables -t nat -A POSTROUTING -m addrtype --src-type LOCAL --dst-type UNICAST -j MASQUERADE

sysctl -w net.ipv4.conf.all.route_localnet=1
```

2. `loopbackInterfaces` would be more robust and useful in most cases than `loopbackIps` as IPs can change. Though if we could loopback 127.0.0.1 there probably isn't much of a use case for that anyway.

3. As far as I can work out there is currently no way to forward the same port on different host interfaces. For example, eth0 with 1.1.1.1 and eth1 with 2.2.2.2. Please correct me if I'm wrong but I don't believe it's possible to bind the different host IPs e.g. 

```
(eth0) 1.1.1.1:80 -> 192.168.100.1:80
(eth1) 2.2.2.2:80 -> 192.168.100.2:80
```


Example use cases:
a. I'm running a server with an internal and external IPs. I want to serve one website to people on the local network and another to the internet.
b. I have a vps running a game server that has to use a specific port. I have two servers with different mods/instances configured so I have two public IPs.
c. I'm running a server with different websites on different IPs 

For this we'd need something more like:

```
nat.eth0.forwardPorts = [ 
  {
    destination = "192.168.100.1:80";
    proto = "tcp";
    sourcePort = 80;
  }
];

nat.eth1.forwardPorts = [ 
  {
    destination = "192.168.100.2:80";
    proto = "tcp";
    sourcePort = 80;
  }
];

```

Again, I might be misunderstanding the implementation but from the documentation I can't see how this is possible in the current state.



Thinking aloud, I wonder if port forwarding should be it's own module rather than part of NAT but I'm not really concerned where it fits. I actually quite like the option sitting in containers since it maps neatly onto existing docker workflows but we could have `containers..portFoward` configure the nat (or hypothetical portfoward module) rather than its own implementation but that is currently not feasible due to the limitations above
