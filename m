From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/dhcpcd: harden and run as unprivileged user
Date: Sun, 13 Oct 2024 12:29:28 +0000
Message-ID: <336988.c2408960783@nixpkgs.nixlore.dev>
In-Reply-To: <336988@nixpkgs.nixlore.dev>
References: <336988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336988#issuecomment-2408960783
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are errors in the logs of the dhcpcd service:
```
(e-dhcpcd)[761]: dhcpcd.service: Failed to set up mount namespacing: /run/resolvconf: No such file or directory
(e-dhcpcd)[761]: dhcpcd.service: Failed at step NAMESPACE spawning /nix/store/yr3ywvhmbcpd6w2hm0jbgj09y7saij6g-migrate-dhcpcd: No such file or directory
```
and
```
dhcpcd[910]: /nix/store/waiskclr9v15ws56hb33n82wyixgp6pz-openresolv-3.13.2/sbin/.resolvconf-wrapped: line 945: /run/resolvconf/metrics/0001002 enp1s0.dhcp: Permission denied
```
