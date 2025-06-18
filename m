From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos: Add meta.tests
Date: Wed, 18 Jun 2025 10:36:47 +0000
Message-ID: <413892.c2983663027@nixpkgs.nixlore.dev>
In-Reply-To: <413892@nixpkgs.nixlore.dev>
References: <413892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413892#issuecomment-2983663027
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note: I might be missing something in the following, because I don't know the module system well enough. I couldn't find a way to get back a list of the *files* for the tests belonging to a module.

This would be helpful for things like maintainer pings, for example. If I see a test file is touched and I can connect it easily to modules that depend on this test, then I can ping those maintainers. See also #413097, where the idea is to get module maintainers from changed files for modules.

I think the problem is the indirection through `nixosTests`. With #386873 in mind, I wonder whether `meta.tests` could just take a list of paths to the test files? We could then still take this list and `runTest` on them. I'm not sure how that would work with `runTestOn`, though.

This would kind of move the definition of "treat this file as a test", which currently happens in `all-tests.nix`, into the module. Could this eventually replace `all-tests.nix` and create `nixosTests` *from* `meta.tests`? One step further, this would potentially allow a more "by-name" structure for modules, where I put the `postgresql.nix` module and all its tests into one directory...

The alternative, to get that mapping back from tests to their file, would be something like `meta.position`, that we have for packages. Aka `runTest` could keep track of the imported file name and put it into `meta`.

Or maybe a combination of both?

TLDR: I'm not sure whether the current interface of `{ nixosTests }: ...` is good.
