From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] WIP: implement a secret vars store in nixpkgs
Date: Sat, 11 Apr 2026 10:27:15 +0000
Message-ID: <370444.c4229267560@nixpkgs.nixlore.dev>
In-Reply-To: <370444@nixpkgs.nixlore.dev>
References: <370444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370444#issuecomment-4229267560
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As one of the [main contributors to Clan](https://git.clan.lol/clan/clan-core/activity/contributors), where this system originated, I want to share some concerns that I think are worth resolving before upstreaming.

I agree with Kiara's flags. One of the unresolved core issues is that the system introduces an impure evaluation feedback loop: `evaluate → generate → filesystem state → evaluate`. This creates subtle correctness problems that we haven't formally solved in Clan yet. The current Clan implementation works because of strict (unbespoke) conventions, not because the underlying model is provably correct. 

We neither formally specified under which constraints the model is correct nor solved the base model. Lots of open architectural questions in the Clan issue tracker at git.clan.lol that are directly relevant here.

I'm currently working on a larger refactor of this system in Clan to address some of them. I'd consider Clan's current state an early-stage exploration of the concept. Valuable for surfacing the design space, but not yet mature enough for I would recommend upstreaming into nixpkgs. 

In my role as nixpkgs maintainer i would not recommend doing so now because it risks calcifying an architecture we know has unresolved problems, which would make it significantly harder to fix later. 

If you're interested in collaboration, best to reach me via Matrix.
