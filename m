From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] teams/ci: init
Date: Wed, 18 Jun 2025 22:34:04 +0000
Message-ID: <416459.c2985907854@nixpkgs.nixlore.dev>
In-Reply-To: <416459@nixpkgs.nixlore.dev>
References: <416459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416459#issuecomment-2985907854
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am only a bit concerned that the list of people is currently a bit small.

I don't see a small team as an intrinsic problem, it shouldn't _dictate_ who actually reviews CI-related changes; anyone is welcome to. Rather it should _describe_ who is interested in the subject.[^1]

If the number of interested parties _is_ a problem, then it's still a problem _without_ a team, just a less visible one :wink: 

I'd argue having a team is the first step in encouraging new people to join it.

> Could we for transition maybe allow all committers to bypass CI until we gained more confidence with the process and we have a bigger pool?

I think this discussion will be more relevant when we actually start discussing/implementing rulesets that require status checks. Until then, the CI team is no different from any other nixpkgs team.

That said, this _is_ an example of where team size could become a practical issue; if the team were the only ones with bypass permission and it turned out bypasses were needed too often for the team to keep up with.

I assume some other teams would also get bypass permission, e.g. the security team and org owners? Maybe it'd be treated similarly to commit bit, and the committer delegation team could also decide who gets the additional "bypass bit"?

Whether or not enough active committers can bypass would be something we'd have to continually review.

> think twice before hitting a red "Bypass required checks" button. I think if we catch someone abusing this, we probably should rethink their commit rights in the first place.

100%, any bypass should always be for exceptional circumstances, or for implementing a change to CI that fails the old CI. The former should be done extremely rarely and with a lot of consideration. The latter _should_ never affect the actual NixOS or nixpkgs outputs consumed by end-users, only the CI workflows.

[^1]: This reminds me of how grammar rules, dictionaries, etc are intended by linguists as "descriptive", but they're often used by nit-pickers to be "prescriptive" :book:
