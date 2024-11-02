From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] postgresql: improve passthru.tests
Date: Sat, 02 Nov 2024 13:51:07 +0000
Message-ID: <352966.c2452996724@nixpkgs.nixlore.dev>
In-Reply-To: <352966@nixpkgs.nixlore.dev>
References: <352966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352966#issuecomment-2452996724
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe we want to have a small script in `maintainers/scripts` that lets you run tests for all postgresql versions and optionally only a subset of versions or a subset of tests?

I don't find myself in the scenario "only a subset of tests" often, I think. But of course, when working on the test itself.. you'd want to run that with all versions. So I think we should add back all the versions to each `nixosTests`. They could live alongside the passthru.override.

What I do find myself in often is: Run *everything* for a specific PG version (e.g. when adding a new major version) or run *everything* for all pg versions (when changing generic.nix etc.). And both includes all the extensions as well.

Both is currently annoying to do.

I wonder whether we'd actually need a `top-level/release-postgresql.nix` file? I haven't looked too much into that, yet, though. Could I easily build everything in there locally?
