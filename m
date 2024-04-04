From: "rhendric" <rhendric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Feature request: new meta attr for source code repository
Date: Thu, 04 Apr 2024 01:25:08 +0000
Message-ID: <293838.c2035919931@nixpkgs.nixlore.dev>
In-Reply-To: <293838@nixpkgs.nixlore.dev>
References: <293838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/293838#issuecomment-2035919931
X-GitHub-Login: rhendric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > That's hard to test
> 
> it's really not, it's basically just nesting two for-each loops.

That'll test that it works in the specific configuration that it's tested in. But a given `src` could depend on any configuration value, not just system, and you aren't going to test every possible permutation in CI.

> > hard to guarantee going forward.
> 
>   1. nixpkgs doesn't guarantee stability outside of stable releases
>   2. i've only ever seen one pattern that breaks this expectation: indexing src based on the value of the current system

Yeah, so this really comes down to a risk appetite thing. If you're a move-fast-break-things person, you might see the risk as worth it. You're looking at the things you see and saying they don't look so bad. I'm looking at the spaces where there can be things I don't see and saying why risk it? I don't think there have been enough eyeballs on this for me to feel comfortable with work that has a good chance of slipping time bombs into Hydra, which take precious time and effort to resolve. Particularly when consumers who want this logic can shoulder the burden of evaluating it themselves. Why not start there and propose moving things into Nixpkgs after you've proved the value of the work?
