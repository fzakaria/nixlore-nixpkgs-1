From: "savyajha" <savyajha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefly-iii: Streamlined Derivation
Date: Mon, 24 Jun 2024 17:08:54 +0000
Message-ID: <322199.c2187033676@nixpkgs.nixlore.dev>
In-Reply-To: <322199@nixpkgs.nixlore.dev>
References: <322199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322199#issuecomment-2187033676
X-GitHub-Login: savyajha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@PatrickDaG I felt this refactoring of the package was needed because the original way of splitting the npm and composer builds was causing some of the built javascript files in the `firefly-iii-assets` package to not be transferred into the final `firefly-iii` package (from the `resources` directory, specifically).

This also allows `nix-update` to update all hashes in the derivation. Given that firefly-iii is [listed on repology](https://repology.org/project/firefly-iii/versions), I think we shouldn't need an explicit `updateScript`?

In addition, I've added you to the maintainers as well.
