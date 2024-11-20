From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] replaceVars: allow exemptions
Date: Wed, 20 Nov 2024 07:37:25 +0000
Message-ID: <357395.c2487736921@nixpkgs.nixlore.dev>
In-Reply-To: <357395@nixpkgs.nixlore.dev>
References: <357395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357395#issuecomment-2487736921
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I like the idea, but I don’t love `false` here, semantically. (What would `true` be?)
> 
> I would prefer `null` or perhaps an explicit placeholder value, if those are options.

I started to write this comment to argue for the semantics of `false`.. only to convince myself that `null` has even better semantics. "false" means "don't replace this / disable replacing" for me, which is more of an "imperative" style. But null doesn't only mean "absent", but also "unknown" - and I like that semantic very much. "I don't know that value, yet, I will handle it later.". In that sense, it's a more declarative approach.
 
> (Or, semi‐serious straw proposal: `foo = "@foo@";` would “naturally” have the semantics we want… (and would simplify the implementation, since we could continue doing the replacement and just treat `@foo@`s present in the replacements as things to ignore during scanning?))

I like the idea, but that would open a can of worms: If `foo = "@foo@"` was a thing, you could reasonably expect `foo = "@bar@"` and `foo = "@foo@/something/else` to work, too. But I don't see how to put those into grep's regex, so that the check phase will actually work.
