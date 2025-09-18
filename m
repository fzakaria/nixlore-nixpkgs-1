From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] writeClosure: add `paths` pre-instantiation filtering and sorting
Date: Thu, 18 Sep 2025 21:40:06 +0000
Message-ID: <300722.c3309804237@nixpkgs.nixlore.dev>
In-Reply-To: <300722@nixpkgs.nixlore.dev>
References: <300722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300722#issuecomment-3309804237
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It turns out that the order of the paths taken by exportReferencesGraph doesn't affect the output content, as exportReferencesGraph sorts the printed paths by hashes.

Nice. It would change the IA outPath of `writeClosure [...]`, however.

> I guess the question I rather wanted to ask is (I'm not particularly familiar with lazy languages, this is probably very basic): does sort limit parallelism in any way? The worst case I imagine is when builds are scheduled e.g. two at a time and have to complete before sort decides which elements to compare next

Hello myself from a year back, you were lazy and also wrong about most things. In normal Nix, this would sort by IA hashes. Even in CA Nix this would sort by the unresolved outPaths, which functionally behave same as IA hashes. Sorting does is a synchronization point, but it hardly matters because (1) Nixpkgs already big, (2) Nix already slow. To conclude, I'm now in favour of sorting and deduping.

Out of aesthetic considerations, I would have preferred `ORDER BY lib.getName, outPath`, so paths are first "grouped" by their highly-non-random names, and then ties are resolved by their highly-random hashes. That would be, of course, just a waste of computation
