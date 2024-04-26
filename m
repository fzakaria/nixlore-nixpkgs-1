From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Service network-addresses-<iface>.service fails if an address is already assigned to an interface.
Date: Fri, 26 Apr 2024 08:01:04 +0000
Message-ID: <306841.c2078843092@nixpkgs.nixlore.dev>
In-Reply-To: <306841@nixpkgs.nixlore.dev>
References: <306841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/306841#issuecomment-2078843092
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There is ip addr replace, that looks better than add+del

Nice, it says it doesn't fail if the address already exists, so it would dispense the error checking part.

> if there is additional configuration associated with IP address

Yeah, it could mess with SIIT tunnels and services already bound to that address.

The only advantage of del+add is that it would reset the lifetime and the flags (mngtmpaddr, nodad, etc.), so the final state is always consistent.
However, I just checked and replace does this as well, so it seems perfect for our use case.

Can you make a PR?
