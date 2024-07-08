From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flake: configure nix fmt
Date: Mon, 08 Jul 2024 16:53:29 +0000
Message-ID: <325575.r2163877216@nixpkgs.nixlore.dev>
In-Reply-To: <325575@nixpkgs.nixlore.dev>
References: <325575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325575#pullrequestreview-2163877216
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Yeah as @superherointj explains, it doesn't really make sense to do this right now. The next step is to format (pretty much) all of Nixpkgs and enforce it for all new files with CI, like I'm doing in https://github.com/NixOS/nixpkgs/pull/322537. Even after that we still can't have `nix fmt`, because there's going to be PRs that get merged with unformatted files for a while still (because CI doesn't run unless you update a PR). This should fizzle out over the following weeks/months though, and at some point there won't be any PRs that haven't been running with CI that enforces formatting, at which point we can fully enforce it and use `nix fmt` :)

Beyond that, there's other minor problems with this:
- `nix fmt` is too slow, we should prefer `treefmt`, which caches results and works in parallel
- We need to use the pinned `nixfmt` version, see the `shell.nix` file added in https://github.com/NixOS/nixpkgs/pull/322512
