From: "presto8" <presto8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/avahi: fix mDNS name resolution
Date: Sun, 28 Jan 2024 23:36:49 +0000
Message-ID: <281819.c1913760740@nixpkgs.nixlore.dev>
In-Reply-To: <281819@nixpkgs.nixlore.dev>
References: <281819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281819#issuecomment-1913760740
X-GitHub-Login: presto8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> But you'll notice that ping now does not print `htpc.local`, but `htpc.int.bjornfor.name`, which is the FQDN for the machine, as defined by dnsmasq on my router/dns/dhcp server.

Wow, that is just bizarre. I wonder if your DHCP server has an mDNS resolver and it resolves htpc.local, but then it notices that that MAC address matches the FQDN so it just serves that instead. Isn't DNS fun :)

It may be a bridge too far, but I think if you were to change your DNS on your system to 1.1.1.1, then (finally) the .local would stop resolving.

I am not sure what to do about this change request though. Is it possible to add a warning if the user enables Avahi mDNS but does not have systemd-resolved enabled? Then at least that user would know how to fix it. Maybe nobody is even using .local without systemd-resolved. I myself try to use defaults wherever possible, so I left systemd-resolved set to its default value of disabled.
