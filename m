From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/dhcpcd: harden and run as unprivileged user
Date: Fri, 25 Oct 2024 07:22:45 +0000
Message-ID: <336988.c2437079575@nixpkgs.nixlore.dev>
In-Reply-To: <336988@nixpkgs.nixlore.dev>
References: <336988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336988#issuecomment-2437079575
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> seems like it also needs"/proc/sys/net/ipv4" added to ReadWritePaths?

I haven't seen this one before, strange. It looks correct: it appers to be writing to `/proc/sys/net/ipv4/conf/%s/promote_secondaries`.

> Oct 25 16:27:54 fracture dhcpcd[2969]: /nix/store/waiskclr9v15ws56hb33n82wyixgp6pz-openresolv-3.13.2/sbin/.resolvconf-wrapped: line 945: /run/resolvconf/metrics/0001002 enp1s0.dhcp: Permission denied

This one is puzzling, because it's resolvconf itself that is creating the file (if you look at line 945) and the directory is writable. I still haven't figured out whats going on exactly. Anyway, if you have a single interface metrics don't matter.

EDIT: just for my curiosity, does you DHCP server provide more than one IP address?
