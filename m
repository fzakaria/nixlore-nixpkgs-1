From: "aMOPel" <aMOPel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] buildDenoPackage: init
Date: Mon, 14 Jul 2025 16:19:05 +0000
Message-ID: <419255.c3070181389@nixpkgs.nixlore.dev>
In-Reply-To: <419255@nixpkgs.nixlore.dev>
References: <419255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419255#issuecomment-3070181389
X-GitHub-Login: aMOPel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If I understand your graph right, I don’t think you can have a derivation that produces one FOD output and one non‐FOD output. So annotating the JSON would have to be a separate derivation.

I guess my graph is a little misleading there. The single FOD fetcher just produces a directory of all the fechted files, as well as the annotated json file. So the hash of the FOD will also be over the annotated lockfile, but should not be a problem from what I understand.

> We probably don’t want the cache conversion to be a separate derivation from the actual build of the package, because it will bloat cache.nixos.org

This is a very interesting point :D good lord this is so much more complex, than I ever hoped for.

When you say

> “FOD that analyses the lock file, does all the fetching, and processes as little as possible” + “language‐specific builder that consumes the FOD output, converts it as appropriate, and does the build”

Does it mean this:

Instead of making the directory structure transformer an extra derivation,
it is just a build step when building the package?
The graph above is just about the fetcher. The result is fed into the package build.
So I can also just feed the results of either of the two fetcher variants into the package build itself, and have the directory structure transformer be a script, which is executed somewhen before the `buildPhase` of the package build.

> There may be Deno packages that have no lock file checked in upstream. Ideally we convince upstreams to fix this, but sometimes they’re unwilling. We would still like to be able to package these in Nixpkgs. Usually, what we do there is accept generating and vendoring a lock file in Nixpkgs for that case and do importCargoLock or equivalent. I think that your current design would not permit this, because the conversion derivation in the middle would be IFD.

Oh no :smile: So what you're saying is that there also needs to be a lockfile transformer equivalent in nix code.

With the architecture above, I wanted to reduce the duplication of the per language logic as much as possible.
After all, the single FOD fetcher and the "import from lock" fetcher both have basically the same logic, just in different languages and with slightly different outputs.

This duplication is 10 times worse for the deno fetcher, because there are so many edge cases and variations.
Writing and maintaining that code twice does not sound like fun.

So the way I see things now, I will only write the whole derivation build time pipeline. The nix eval time pipeline pretty much exists now, but there are some remaining issues, and the way I wrote it, it is not yet compatible with what is planned now. So I think I'm gonna cut it for now.

Does the adapted the graph look better to you?

![builder-architecture drawio](https://github.com/user-attachments/assets/1769fa8c-9b7e-41c4-b9d5-6890238ebc34)
