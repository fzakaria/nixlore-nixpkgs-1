From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.watchdog: fix build
Date: Sun, 30 Mar 2025 14:18:15 +0000
Message-ID: <391331.c2764584269@nixpkgs.nixlore.dev>
In-Reply-To: <391331@nixpkgs.nixlore.dev>
References: <391331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391331#issuecomment-2764584269
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It’s really Nix that should be changing the limit here, since they ship service files that raise it for daemon use. If they want to support non‐daemon use then they should raise the limits to increase package compatibility and reduce impurity. `stdenv` would be more likely to drift from whatever Nix sets it to.

The lines in other packages were only there because of problems with the main NixOS infra in the past and should be removed. I don’t think we should add further hacks given that Nix already tries to provide adequate limits to build packages, especially since even without fixing this in Nix or working around it in `stdenv` it can be solved at the system configuration level.
