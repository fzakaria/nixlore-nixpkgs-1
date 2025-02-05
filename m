From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pkgs/top-level: make package sets composable (reapply)
Date: Wed, 05 Feb 2025 21:10:13 +0000
Message-ID: <376988.c2638028796@nixpkgs.nixlore.dev>
In-Reply-To: <376988@nixpkgs.nixlore.dev>
References: <376988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376988#issuecomment-2638028796
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think fixing all uses of `==` on systems turns this from a relatively small‐scope project into a big one. I think the general plan has been in the direction of making systems more amenable to direct comparison rather than less

That's reasonable. Would it be acceptable to lose `==` equality if `lib.systems.equals` correctly ignored the "input"?

Otherwise I think we'd need to expose/preserve the inputs separately from the elaborated platforms. Which will be more difficult and uglier.

> Maybe in this case *one* set of original inputs is enough, as long as they end up at the same elaboration.

Retaining only one set of inputs when the outputs are identical also sounds reasonable to me, but idk if I'm missing any edge-cases.

If it is sufficient, it'll definitely simplify things.
