From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: migrate to fetchCargoVendor, batch 1
Date: Fri, 24 Jan 2025 02:55:19 +0000
Message-ID: <376038.c2611436202@nixpkgs.nixlore.dev>
In-Reply-To: <376038@nixpkgs.nixlore.dev>
References: <376038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376038#issuecomment-2611436202
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The script is eminently reasonable and trivial to review; thank you.

Planning a reproduction attempt on `x86_64-darwin` (probably won’t help that much to catch platform differences, sadly, as I use a case‐sensitive volume for Nix):

1. `jj new master` (I don’t want to base this on `staging` just for `nix-update` to build `rustc` etc. – hopefully enough stuff will match.)
2. `nix shell nixpkgs#gnused`
3. `jj diff --name-only -r 63bff8c132d17b960f98d3878d10a410ec584472 | xargs sed -i 's/^\(. *\)\(cargoHash\)\b/\1useFetchCargoVendor = true;\n\1cargoHash/'`
5. `jj show` – looks sensible. (Not going to dig into the details here, I’m only interested in reproducing the diff.)
6. `jj new`
7. `jj diff --name-only -r 63bff8c132d17b960f98d3878d10a410ec584472 | cut -d / -f 4 | xargs -P 8 -n 1 nix-update --version=skip`

(and actually I don’t have time to dedicate to babysitting the process right now but I wanted to record my steps for when I do tomorrow or something; it has at least successfully bumped a few hashes that match the commit)
