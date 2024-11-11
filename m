From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Add yarn-berry3 and yarn-berry4 to fetch and use version 2 yarn.lock files
Date: Mon, 11 Nov 2024 17:53:48 +0000
Message-ID: <355053.c2468734298@nixpkgs.nixlore.dev>
In-Reply-To: <355053@nixpkgs.nixlore.dev>
References: <355053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355053#issuecomment-2468734298
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Note also the CI failure.

This is caused by not adding the `yarn-berry3` and `yarn-berry4` to pkgs/by-name which doesn't make sense here 

> Attribute `pkgs.yarn-berry3` is a new top-level package using `pkgs.callPackage ./pkgs/development/tools/yarn-berry { /* ... */ }`.
  Please define it in pkgs/by-name/ya/yarn-berry3/package.nix instead.
  See `pkgs/by-name/README.md` for more details.
  Since the second `callPackage` argument is not `{ }`, the manual `callPackage` in pkgs/top-level/all-packages.nix is still needed.

>- Attribute `pkgs.yarn-berry4` is a new top-level package using `pkgs.callPackage ./pkgs/development/tools/yarn-berry { /* ... */ }`.
  Please define it in pkgs/by-name/ya/yarn-berry4/package.nix instead.
  See `pkgs/by-name/README.md` for more details.
  Since the second `callPackage` argument is `{ }`, no manual `callPackage` in pkgs/top-level/all-packages.nix is needed anymore.

>This PR introduces additional instances of discouraged patterns as listed above. Merging is discouraged but would not break the base branch.
