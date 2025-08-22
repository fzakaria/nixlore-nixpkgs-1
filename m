From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] technitium-dns-server: fix inaccessible state directory
Date: Fri, 22 Aug 2025 16:33:31 +0000
Message-ID: <383225.c3214960623@nixpkgs.nixlore.dev>
In-Reply-To: <383225@nixpkgs.nixlore.dev>
References: <383225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383225#issuecomment-3214960623
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> To adopt the intended behavior with DynamicUser of this PR, I'd have to bump my stateVersion which is quite old and risk encountering other pkg bugs doing similar things.

Yeah, this seems like a bad idea where state version 25.11 is still unstable.

> Other proposals:

These all seem like reasonable ideas to me.

> Determine if it was ever possible to make the original version work and decide to not support legacy mode. The only way I could imagine this working is that someone had to run chown to change the permissions (not very Nix idiomatic!) or override the unit file as I did.

I believe it's possible for it to work if it was installed on an old enough nixos, and then upgraded.  I did reproduce it in a container at one point, but I don't recall how far back I had to go for the initial install.  I should bisect that.
