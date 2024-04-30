From: "WessellUrdata" <WessellUrdata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pairdrop: 1.7.6 -> 1.10.10
Date: Tue, 30 Apr 2024 04:35:23 +0000
Message-ID: <282200.c2084362210@nixpkgs.nixlore.dev>
In-Reply-To: <282200@nixpkgs.nixlore.dev>
References: <282200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282200#issuecomment-2084362210
X-GitHub-Login: WessellUrdata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay I found why it broke. It was caused by upstream's move of `index.js` to a directory somewhere in commit https://github.com/schlagmichdoch/PairDrop/commit/cb72edef20643bf5ff29d7bccbb9a6aa6b1ee712.

To fix this, change https://github.com/NixOS/nixpkgs/blob/7b2f2dfcb787b6a0372cadca20eae9bb811f817f/pkgs/applications/misc/pairdrop/default.nix#L28 to
```bash
makeWrapper ${nodejs}/bin/node "$out/bin/pairdrop" --add-flags "./server/index.js public --rate-limit --auto-restart"
```
which will yield a build that can be ran. I haven't tested if anything else are broken though.

PS: I dug a little deeper and modified the line to make `.pairdrop-unwrapped` work. However, I'm not sure if this is acceptable.
```bash
makeWrapper ${nodejs}/bin/node "$out/bin/pairdrop" --add-flags "$out/lib/server/index.js public --rate-limit --auto-restart"
```
