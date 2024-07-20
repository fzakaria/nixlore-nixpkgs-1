From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/postgresql: add ensureUsers.*.passwordFile option
Date: Sat, 20 Jul 2024 20:22:01 +0000
Message-ID: <326306.c2241284450@nixpkgs.nixlore.dev>
In-Reply-To: <326306@nixpkgs.nixlore.dev>
References: <326306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326306#issuecomment-2241284450
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> See for instance the discussion in [#206467 (comment)](https://github.com/NixOS/nixpkgs/issues/206467#issuecomment-1506704972) / #237838

That discussion seems more concerned with whether the `ensure*` pattern itself is a good idea and I largely agree with the points made. I wouldn't mind if postgres users were stateless just like unix users; that'd be great actually. I never had a need for (semi-) stateful users in either case.

What I don't really see is the relation to this PR because what's added here would work the same whether users are semi-stateful or stateless and would be trivial to migrate to the stateless version if it existed.

Even if it had a direct relation, again, the alternative would be that people would implement this functionality in a decentral/disorganised manner and that'd inherit the same issues of semi-statefulness and adds a few more on top.

> The problem is that this is not only "unclean", but also had an increased maintenance effort during the last two release cycles.

Could you describe the ways in which your forsee this option to increase maintenance overhead? I have never been involved in the maintenance of the postgres module and therefore cannot reasonably judge this aspect.
