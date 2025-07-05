From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/networking: network.target depends on netdev service directly
Date: Sat, 05 Jul 2025 23:59:02 +0000
Message-ID: <421010.c3040462161@nixpkgs.nixlore.dev>
In-Reply-To: <421010@nixpkgs.nixlore.dev>
References: <421010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421010#issuecomment-3040462161
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  It is NixOS default

Part of the problem really, that we expose this interface so prominently, when it is really inferior to any developed network management stack.

> Shouldn't NixOS change it's default backend at some point?

We could flip `useNetworkd` on by default, but then we are still maintaining two interfaces for the same backend. The scripted networking options should be deprecated, but it will be hard, because many people don't generally like touching their network bits once they're set up.

> Has there been deprecation notices that I've missed?

There is broad agreement in #networking:nixos.org to toggle `useNetworkd` on and remove the scripted backend after all relevant options have been implemented in the networkd backend. E.g. https://github.com/NixOS/nixpkgs/pull/420912 is one step in that direction. 

But the scope of scripted networking is just a lot, so it's hard to find people to put work into all of this, when it's not their actual problem, since they don't rely on the interface in the first place.

I don't think there has been any official deprecation notice yet. It's a bit unclear for when to do that, if we want to actually follow the `useNetworkd` route for now.
