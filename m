From: "konst-aa" <konst-aa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] chicken: 5.3.0 -> 5.4.0
Date: Sat, 20 Jul 2024 20:54:32 +0000
Message-ID: <328009.c2241291886@nixpkgs.nixlore.dev>
In-Reply-To: <328009@nixpkgs.nixlore.dev>
References: <328009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328009#issuecomment-2241291886
X-GitHub-Login: konst-aa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I see what happened:

- There was an update to `deps.toml` after the release but before this PR: https://github.com/NixOS/nixpkgs/commit/ccf18649f7b8d9291d830391728e3849fefb2b91
- And, after the release, there was a tree-wide commit that modified `chicken.nix`, which we are also modifying: https://github.com/NixOS/nixpkgs/commit/755b915a158c9d588f08e9b08da9f7f3422070cc. Applying our 266d23ef5dc5127dbe66d272a4707e54ca3e0723 results in a million merge conflicts

How should I go about backporting it then? Should I put up a PR that cherry-picks these six commits?

1) 755b915a158c9d588f08e9b08da9f7f3422070cc (just the change to `chicken.nix`, maybe for both 4 & 5?)
2) ccf18649f7b8d9291d830391728e3849fefb2b91 (first update to `deps.toml`)
3) 266d23ef5dc5127dbe66d272a4707e54ca3e0723 (this PR)
4) 09b16ef79b850d4ef7664b2482ffaf3f6fcc78d0
5) dacbe420fbc1d32d27a63fe6fcfca6e74d4ad25d
6) 9f61def816cc7b72ac50dae865497957e3de050b
