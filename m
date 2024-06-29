From: "chayleaf" <chayleaf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] gradle: add setup hook
Date: Sat, 29 Jun 2024 06:29:25 +0000
Message-ID: <272380.c2198003407@nixpkgs.nixlore.dev>
In-Reply-To: <272380@nixpkgs.nixlore.dev>
References: <272380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272380#issuecomment-2198003407
X-GitHub-Login: chayleaf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another update:

- I don't see any major issues anymore, I think I've resolved basically every open review there was.
- I've switched from nsjail to bwrap, it should probably be a little tighter and I don't see any issues with the existing derivations. Luckily, even if there are issues with it, the update script can be changed with zero rebuilds.
- There was some confusion about why the update script uses `nix-shell`. This is because Gradle can call other commands, including `wget`, `gcc` or `pkg-config`. This requires bringing the entire stdenv and the package's dependencies and not just setting `PATH`. Instead of the old logic where you had to manually add packages for the update script to use and pass them through `builtins.storePath`, I just use `srcOnly` as the Nix shell now.
- SRI (rather than sha256) hashes are possible, but it would require a bit of effort to update all 30 packages' lockfiles again. If I get a second opinion about how a switch would be worth it, I can do it.
