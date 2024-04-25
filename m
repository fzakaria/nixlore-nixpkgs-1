From: "vinnymeller" <vinnymeller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] broom: init at 0.3.0
Date: Thu, 25 Apr 2024 03:30:44 +0000
Message-ID: <306057.r2021411431@nixpkgs.nixlore.dev>
In-Reply-To: <306057@nixpkgs.nixlore.dev>
References: <306057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306057#pullrequestreview-2021411431
X-GitHub-Login: vinnymeller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

The derivation and commit messages look good. Just the maintainer list order failing check + below comments:

## nixpkgs-review

Just because PRs often take a while to get to, I recommend running [nixpkgs-review](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#tested-compilation-of-all-pkgs-that-depend-on-this-change-using-nixpkgs-review) yourself - other people can always verify themselves later as they please.

In this case, running`nix run nixpkgs#nixpkgs-review -- pr 306057` gives me...

Result of `nixpkgs-review pr 306057` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

...this indicates that this PR isn't actually adding the package as expected

## Directory structure

With this derivation defined where it is currently, you'd need an entry in [this file](https://github.com/NixOS/nixpkgs/blob/master/pkgs/top-level/all-packages.nix) to expose the package.

But _most_ new packages should just go in pkgs/by-name/, so this derivation would go in `pkgs/by-name/br/broom/package.nix`

With the file there, you don't need to add an entry to a top-level file, it'll get picked up automagically

This new(er) structure comes from [RFC 140](https://github.com/NixOS/rfcs/blob/master/rfcs/0140-simple-package-paths.md)
