From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/miniflux: vendor & use upstream systemd service
Date: Tue, 09 Jul 2024 15:51:54 +0000
Message-ID: <325037.c2218068789@nixpkgs.nixlore.dev>
In-Reply-To: <325037@nixpkgs.nixlore.dev>
References: <325037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325037#issuecomment-2218068789
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This regresses hardening of the systemd unit in quite a few places:
> 
> * Removes the `SystemCallFilter`, `UMask` and `RestrictAddressFamilies`
> * Introduces `AmbientCapabilities=CAP_NET_BIND_SERVICE` and removes `CapabilityBoundingSet`
> 
> and downgrades our `systemd-analyze security` "exposure level" from 1.2 to 5.5 🫠
> 
> Details here: https://gist.github.com/mweinelt/479e7e2cf80eb5218eb55fbe1e17d8fa

sorry! i absolutely did not intend to give bad advice! when i looked at the upstream unit it was pretty good... i didn't go through in detail, though

> I'd suggest upstreaming our hardening to upstream

given how excellent the upstream unit is i'm sure they will be happy to receive such a PR

> but overall I'm skeptical using vendor systemd units is a good idea

skepticism is fine, but when upstream provides quality units we shouldn't ignore them - we should embrace them --- and if someone decides there is room for improvement then work together with upstream

> I would appreciate a change like #271605 instead.

@mweinelt your stance seems like the right thing to do when upstream doesn't care about `systemd` units, security, or is generally uncooperative... but in the rare case that we find an upstream that aligns with our ideas i really suggest we don't ignore them and instead work together - can you see my point of view here?

---

> If I understand correctly, we can override the service options provided by upstream .service file, so why not re-add the ones missing?

exactly! this seems like a big win to me

and i'm sorry this turned out to be way more laborious than what you signed up for here @NotAShelf :sweat: ...hopefully my input has at least familiarized yourself with an interesting set of options NixOS has!

---

> But I would like a clear consensus on what is the better approach.

@mweinelt what do you think about the proposal from @NotAShelf that i fully support?
