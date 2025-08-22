From: "kylemanna" <kylemanna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] technitium-dns-server: fix inaccessible state directory
Date: Fri, 22 Aug 2025 15:55:36 +0000
Message-ID: <383225.c3214862133@nixpkgs.nixlore.dev>
In-Reply-To: <383225@nixpkgs.nixlore.dev>
References: <383225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383225#issuecomment-3214862133
X-GitHub-Login: kylemanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

TBH, I don't know how many people can have the legacy configuration and it actually works? It seems to me this has been broken out of the box for 6+ months when this PR was opened.

I immediately hit this issue trying to use this pkg last week and was forced to override using `systemd`, effectively doing what this PR does but more rigid.

To adopt the intended behavior with `DynamicUser` of this PR, I'd have to bump my `stateVersion` which is quite old and risk encountering other pkg bugs doing similar things.

Other proposals:
* Add something like `services.technitium-dns-server.legacyStateDir = bool` whose default is set by the `stateVersion` and easily overriden as I'd immediately do.
* Explore how bad/disruptive it would be to coalesce the files to the correct place with `mv` and `chown`
* Determine if it was ever possible to make the original version work and decide to not support legacy mode. The only way I could imagine this working is that someone had to run `chown` to change the permissions (not very Nix idiomatic!) or override the unit file as I did.
