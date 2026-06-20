From: "Hyffer" <Hyffer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: docker: Missing forward rules for custom bridge network
Date: Sat, 20 Jun 2026 03:22:31 +0000
Message-ID: <417641.c4756183820@nixpkgs.nixlore.dev>
In-Reply-To: <417641@nixpkgs.nixlore.dev>
References: <417641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/417641#issuecomment-4756183820
X-GitHub-Login: Hyffer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> NixOS 26.05 uses iptables-1.8.13, so perhaps this is "closed" now?

I upgraded to NixOS 26.05 with iptables-1.8.13, and Docker Engine 29.5.3. Now my problem is solved!

---
iptables 1.8.11:
```
Chain DOCKER-CT (1 references)
 pkts bytes target     prot opt in     out     source               destination
    0     0 ACCEPT     all  --  *      docker0  ::/0                 ::/0                 ctstate RELATED,ESTABLISHED
```
iptables v1.8.13:
```
Chain DOCKER-CT (1 references)
 pkts bytes target     prot opt in     out     source               destination
  472  275K ACCEPT     all  --  *      br-fed7a13493a4  ::/0                 ::/0                 ctstate RELATED,ESTABLISHED         <-- correctly shows up
    0     0 ACCEPT     all  --  *      docker0  ::/0                 ::/0                 ctstate RELATED,ESTABLISHED
```
