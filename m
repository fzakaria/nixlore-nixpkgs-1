From: "Infinidoge" <Infinidoge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tailscale: interface should be up prior to service finish
Date: Thu, 10 Apr 2025 18:01:14 +0000
Message-ID: <396399.r2757781079@nixpkgs.nixlore.dev>
In-Reply-To: <396399@nixpkgs.nixlore.dev>
References: <396399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396399#pullrequestreview-2757781079
X-GitHub-Login: Infinidoge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I hate the need for an entire script for this, however from looking over it, it seems pretty solid to me. However it is worth noting that `tailscaled-autoconnect` is only used with `authKeyFile`, so documentation should reflect that the `after` can only guarantee it in that circumstance.

IMO: It may be worth adding this as a requirement for `network-online.target` and direct people to use that where possible, as that is more likely to be useful
