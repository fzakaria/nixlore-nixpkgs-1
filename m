From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dhcpcd: fix race between namespace setup and resolvconf
Date: Mon, 14 Oct 2024 06:23:57 +0000
Message-ID: <348305.c2410128934@nixpkgs.nixlore.dev>
In-Reply-To: <348305@nixpkgs.nixlore.dev>
References: <348305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348305#issuecomment-2410128934
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, so it has nothing to do with dhcpcd! It's the test `grep -q 2001:db8::1 /etc/resolv.conf` I added that fails for networkd. It seems networkd is ignoring the RDNSS from the router advertisement, it should support that, in theory:
```
       UseDNS=
           When true (the default), the DNS servers received in the Router Advertisement will be used.

           This corresponds to the nameserver option in resolv.conf(5).

           Added in version 231.
```
