From: "TRPB" <TRPB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Option to allow containers to bind to specific interfaces
Date: Sun, 21 Jul 2024 12:22:45 +0000
Message-ID: <328812.c2241592058@nixpkgs.nixlore.dev>
In-Reply-To: <328812@nixpkgs.nixlore.dev>
References: <328812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328812#issuecomment-2241592058
X-GitHub-Login: TRPB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, I can't find very much documentation on that and the test coverage is minimal.

Do you have an example of binding a port to `127.0.0.1`? 


I have this setup:

```
  networking.nat = {
    enable = true;
    internalInterfaces = [ "lo" "eno2" ];
    externalInterface = "ve-web@if2";
    forwardPorts = [
      {
        sourcePort = 80;
        proto = "tcp";
        destination = "192.168.100.11:80";
      }
    ];
  };
```

I'll update the PR to add the NAT portforwarding rules instead of using socat if I can get it to work.

I'm trying to map `localhost` or the IP from `eno2` to the container but can't connect. 
`curl 192.168.100.11` works, but `curl localhost` or `curl [eno2 ip]` does not. What am I missing here?

I have the various sysctl options set to allow forwarding:
```
  boot.kernel.sysctl = {
    "net.ipv4.conf.all.forwarding" = 1;
    "net.ipv4.conf.default.forwarding" = 1;
    "net.ipv4.conf.eno2.route_localnet" = 1;
  };
```


edit: And looking at the options, I don't think that approach will allow me to have different port forwarding rules for different external interfaces? 


Seems I'm not the only one:

https://discourse.nixos.org/t/networking-nat-not-working-as-expected-for-nixos-container-networking/41050
https://discourse.nixos.org/t/struggling-to-forward-a-localhost-port-to-another-port-on-localhost/28278
