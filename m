From: "MakiseKurisu" <MakiseKurisu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/incus: add AppArmor rules
Date: Wed, 05 Mar 2025 17:47:56 +0000
Message-ID: <386060.c2701656168@nixpkgs.nixlore.dev>
In-Reply-To: <386060@nixpkgs.nixlore.dev>
References: <386060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386060#issuecomment-2701656168
X-GitHub-Login: MakiseKurisu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it's more about removing the potential attack vector and the principle of minimal permission. Nix store is world readable which is why you should not put clear secret there, but well misconfiguration happens, and that's when a strict rule can make a difference. If you use AA you probably care about those things.

Though a correct implementation will probably need to parse the selected Incus derivation, find the underlying binaries (tar, xz, dnsmasq, etc.), and then generate a list of used so's. That feels way too complex, so I'm doing some broad rules now. However, the "container CPU limits can be hotplug changed" failed, and I don't see any obvious AA denies (`apparmor="DENIED"`):

```
machine: Waiting for successful exec: nproc | grep '^1$'
(finished: Waiting for successful exec: nproc | grep '^1$', in 0.12 seconds)
(finished: subtest: container CPU limits can be managed, in 4.77 seconds)
subtest: container CPU limits can be hotplug changed
machine: must succeed: incus config set container-systemd1 limits.cpu 2
(finished: must succeed: incus config set container-systemd1 limits.cpu 2, in 0.10 seconds)
machine: must succeed: sleep 1
(finished: must succeed: sleep 1, in 1.04 seconds)
machine: Waiting for successful exec: nproc | grep '^2$'
machine # [   44.713307] dhcpcd[763]: vethba0376a9: probing for an IPv4LL address
machine # [   49.009586] dhcpcd[763]: vethba0376a9: using IPv4LL address 169.254.201.150
machine # [   49.010516] dhcpcd[763]: vethba0376a9: adding route to 169.254.0.0/16
Test "container CPU limits can be hotplug changed" failed with error: "action timed out after 90 seconds"
cleanup
```
