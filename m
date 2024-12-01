From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ndppd race condition with network interface renaming
Date: Sun, 01 Dec 2024 06:50:21 +0000
Message-ID: <360393.c2509602120@nixpkgs.nixlore.dev>
In-Reply-To: <360393@nixpkgs.nixlore.dev>
References: <360393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/360393#issuecomment-2509602120
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Huh.… given that the module actually knows about the interface names this might actually work.
I'm not sure about whether extra escaping is needed (interfaces with a dash in the name for instance).
It also seems like *ndppd* does not support wildcards (untested, just looking at the man-page) so this would probably work in all cases.
The unit would also work with virtual interfaces.

The only issue I can think of, and I swear I would've included that in the OP if it came to mind then, is that the target interface when using *auto* may not have its routes set and therefore NDP may be proxied to a less specific route, which wouldn't be much of a problem I think, but depending on *network-online.target* would solve that.
I also have no clue how the `iface` option behaves (i.e. whether the destination interface is bound to on-demand, which makes sense given `auto` exists) or whether that one would also fail.

I can't test any of that last part right now, but for me either solution would work (the netdev or network-online) as far as I can tell.
