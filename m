From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] typst: add initial support for typst packages
Date: Wed, 19 Mar 2025 00:35:30 +0000
Message-ID: <369283.r2696555500@nixpkgs.nixlore.dev>
In-Reply-To: <369283@nixpkgs.nixlore.dev>
References: <369283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369283#pullrequestreview-2696555500
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updating a package set like `typstPackages` with only the [attribute set update](https://nix.dev/manual/nix/2.26/language/operators#update) won't update the dependent packages (reverse dependencies).

Consider making `typstPackages` extensible, and use the final state of the package to specify dependencies. For example, the packages to be assigned to `typstDeps` should be assigned from the final package set, as well as the "default version" of a package. For example, the `typstPackages` argument passed to each package should be set to the `final` package set, and `polylux = final.polylux_0_4_0`.

An additional benefit of such scheme is that you cold defined, say `polylux_0_4_1` during the extension, and override `polylux = final.polylux_0_4_1`.

The `typst-packages.nix` suggestions are unformatted for simplicity. Please format it to make the CI if you would like to adopt them.

I'm sorry for requesting yet another structural changes after this prolonged review. Still, it's easier to do it now so that we could avoid massive compatibility layers when refactoring after releases.
