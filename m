From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/miniflux: vendor & use upstream systemd service
Date: Tue, 09 Jul 2024 15:05:15 +0000
Message-ID: <325037.r2166598203@nixpkgs.nixlore.dev>
In-Reply-To: <325037@nixpkgs.nixlore.dev>
References: <325037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325037#pullrequestreview-2166598203
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This regresses hardening of the systemd unit in quite a few places:

- Removes the `SystemCallFilter`, `UMask` and `RestrictAddressFamilies`
- Introduces `AmbientCapabilities=CAP_NET_BIND_SERVICE` and removes `CapabilityBoundingSet`

and downgrades our `systemd-analyze security` "exposure level" from 1.2 to 5.5 :melting_face: 

Details here: https://gist.github.com/mweinelt/479e7e2cf80eb5218eb55fbe1e17d8fa

I'd suggest upstreaming our hardening to upstream first, but overall I'm skeptical using  vendor systemd units is a good idea, as long as we care more about the deployment aspect than the upstream does.

I would appreciate a change like https://github.com/NixOS/nixpkgs/pull/271605 instead.
