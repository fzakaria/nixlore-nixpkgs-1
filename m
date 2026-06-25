From: "Stebalien" <Stebalien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/resolved: drop !UNAVAIL=return
Date: Thu, 25 Jun 2026 16:49:57 +0000
Message-ID: <291821.c4802080011@nixpkgs.nixlore.dev>
In-Reply-To: <291821@nixpkgs.nixlore.dev>
References: <291821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291821#issuecomment-4802080011
X-GitHub-Login: Stebalien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was curious (I don't actually use systemd-resolved for various reasons) and did some digging here: `[tryagain=continue]` tries the _next_ resolver, it doesn't try _retry_.

This "fix" likely "works" in this case because the fallback `dns` module queries the server configured in `/etc/resolv.conf`. If everything is configured correctly, this will be systemd-resolved's stub resolver. Literally:

> Oh, resolved is overloaded? Let's make our query again with no backoff using a more expensive mechanism (DNS over UDP).

It likely works because the kernel is queuing the UDP packet. But adding more (kernel level!) queues is rarely the right solution.

The `nss-resolve(8)` man page recommends `[!UNAVAIL=return]` because systemd-resolved:

1. Checks /etc/hosts (no need for the `files` module).
2. Does upstream DNS queries (no need for the `dns` module).
3. Performs any required mDNS queries (no need for any mdns/avahi modules).
