From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Enable enforcement of `pkgs/by-name` for new packages (by updating the pinned version)
Date: Fri, 19 Jan 2024 12:49:27 +0000
Message-ID: <281835.c1900357449@nixpkgs.nixlore.dev>
In-Reply-To: <281835@nixpkgs.nixlore.dev>
References: <281835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281835#issuecomment-1900357449
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am [reverting a removal in my branch](https://github.com/NixOS/nixpkgs/commit/87026955eb45165770351e770e40860b757d4ec6#diff-ab5748dc9567516fefba8344056b51ec1866adeace380f46e58a7af3d619ea22) on top of that PR , so there is a new package added and the script fails like expected.

I see, makes sense!

> What would be the workflow if e.g. a new version of nodejs would be added? Do would now need to go to pkgs-by-name?

Indeed that would be the new way to do it. It could be refactored to a `callPackages` and live outside `pkgs/by-name` too though.

> Also would the CI then fail for all PRs until nixos-unstable moved?

CI compares the PR head against the _base_ branch of the PR, so `nixos-unstable` isn't relevant for it. If a top-level `callPackage` package didn't exist in the base branch, but does exist in the PR, and it's not defined via `pkgs/by-name`, only then CI fails.

And here's a hack if you really need to: PRs that only fail this new "should be moved to pkgs/by-name" check can still be merged, they won't break master. This can still be used in case we discover that `pkgs/by-name` doesn't work well for some edge cases. Generally refactoring to adhere to `pkgs/by-name` is preferable though. Ping me if that doesn't work.
