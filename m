From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/attrsets: add mapAttrsToListRecursive(Cond) function
Date: Tue, 09 Sep 2025 11:09:15 +0000
Message-ID: <395160.c3270198793@nixpkgs.nixlore.dev>
In-Reply-To: <395160@nixpkgs.nixlore.dev>
References: <395160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395160#issuecomment-3270198793
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm wondering if it would be better to change `f : AttrSet -> Bool` to `f : a -> Bool`, and then testing the leaf nodes for inclusion. Then you should be able to add `!(isAttrs value) ||` to the condition to achieve the same result as what is done currently. Since it's merged so recently, maybe we could redo the implementation quickly before anyone starts using it? Although, I wonder if the `map` naming would be accurate anymore?

I don't think we should change that, because this is how all the other `xxxCond` functions behave as well, right? This condition is just to decide whether to recurse into an attrset or not, by definition.
