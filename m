From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nekoray: fix TUN functionality
Date: Tue, 27 May 2025 07:33:50 +0000
Message-ID: <410840.c2911475451@nixpkgs.nixlore.dev>
In-Reply-To: <410840@nixpkgs.nixlore.dev>
References: <410840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410840#issuecomment-2911475451
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`resolvectl` shows
```
Link 90 (nekoray-tun)
    Current Scopes: DNS LLMNR/IPv4 LLMNR/IPv6 mDNS/IPv4 mDNS/IPv6
         Protocols: +DefaultRoute +LLMNR +mDNS -DNSOverTLS DNSSEC=no/unsupported
Current DNS Server: 172.19.0.2
       DNS Servers: 172.19.0.2
        DNS Domain: ~.
     Default Route: yes
```

```
sudo tcpdump -i nekoray-tun port 53
```

Shows that all traffic goes to `172.19.0.2` which is the same as above. We are good to go, probably.
