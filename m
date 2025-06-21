From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos: Add meta.tests
Date: Sat, 21 Jun 2025 12:26:07 +0000
Message-ID: <413892.c2993555329@nixpkgs.nixlore.dev>
In-Reply-To: <413892@nixpkgs.nixlore.dev>
References: <413892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413892#issuecomment-2993555329
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> My intent is for it to be called through reflection, similar to what `callPackage` does, but something that suits the transition we wish.

Because you mention `callPackage`: I am currently investigating whether `callPackage` can provide `meta.position` for packages with much better quality than the current approach via `mkDerivation`. After all, `callPackage` *already knows* about the filename it imports. Or about the location of the function definition. If this works, I'd want to put package maintainer pings on this better `meta.position` and remove all the approximation in `ci/eval/compare/maintainers.nix`.

Now, applying the same concept to NixOS tests, that I mentioned earlier:

> The alternative, to get that mapping back from tests to their file, would be something like meta.position, that we have for packages. Aka runTest could keep track of the imported file name and put it into meta.

`runTest` equally knows about the location of the test file. I haven't looked into it, yet, but I imagine it should be able to set `meta.position` for test files from that file name.

With this approach, the current `{ nixosTests, ... }: ...` interface would work well for my use case, too.

WDYT?
