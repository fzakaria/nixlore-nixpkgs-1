From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildPython*: pass check-related args whenever specified
Date: Sun, 02 Feb 2025 23:03:34 +0000
Message-ID: <376060.c2629602757@nixpkgs.nixlore.dev>
In-Reply-To: <376060@nixpkgs.nixlore.dev>
References: <376060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376060#issuecomment-2629602757
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As the tree-wide transition is unavoidable (even if the total number of affected packages is not necessarily large), I would prefer resuming (re-implementing) #272177 before the migration to make the effort more meaningful.

As for the `checkArgs`, I prefer an extension-style `passthru.overridePythonCheck` similar to `buildGoModule`'s `overrideModAttrs`.

Here's a worked prototype: https://github.com/NixOS/nixpkgs/compare/staging...ShamrockLee:build-python-passthru-check
It depends on #376372 merging and going from `master` to `staging`, with three commits that
- pass the check-related args directly
- implement optional tests.python-check
- transit `python3Packages.pygments` to use `tests.python-check`

@natsukium @wolfgangwalther Do you think this is a good idea, or should we proceed with the transition directly?
