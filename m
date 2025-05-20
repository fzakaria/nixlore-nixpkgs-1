From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.nix-tree: 0.6.1 -> 0.6.3
Date: Tue, 20 May 2025 18:23:29 +0000
Message-ID: <409117.c2895414308@nixpkgs.nixlore.dev>
In-Reply-To: <409117@nixpkgs.nixlore.dev>
References: <409117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409117#issuecomment-2895414308
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Of course, not a blocker, but just saying: could this be moved into `by-name`? Because currently it's just [an alias](https://github.com/NixOS/nixpkgs/blob/master/pkgs/top-level/all-packages.nix?plain=1#L16463) to `haskellPackages`. I guess since it gets generated into `hackage-packages.nix` it cannot be easily stopped from _not_ being inside `haskellPackages`... I don't know `hackage2nix`, but could `nix-tree` be excluded here or is the juice simply not worth the squeeze?

Welp, while writing/looking up things for this comment I didn't see the one above appear. I guess it doesn't even make sense to move `nix-tree` out then, as it depends on other `haskell-updates` probably, stuff could get out of hand very quickly.
