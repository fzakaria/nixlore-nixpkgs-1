From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/postgresql: improve local peer authentication with default map
Date: Sat, 10 May 2025 08:17:50 +0000
Message-ID: <404315.c2868625877@nixpkgs.nixlore.dev>
In-Reply-To: <404315@nixpkgs.nixlore.dev>
References: <404315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404315#issuecomment-2868625877
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> have each module define their own map, but instead of targeting a specific database like the hydra module does it, those should target a specific database role

Does that mean that _every_ module has to do this? Because, right now local unix auth with is failing for everything except postgres and this definitely has a pretty large fallout.

> WDYT? Is that the direction you're thinking, too?

Ah yeah, that's a good idea. For me, this is mostly a way to control the usage of this in nixpkgs to a certain degree (see the problems of the Hydra module).

If others have special rules or prefer to write the verbatim variant, that's fine IMHO.
