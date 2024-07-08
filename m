From: "Gerg-L" <Gerg-L@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/installation-cd-base: add git & rsync
Date: Mon, 08 Jul 2024 19:15:54 +0000
Message-ID: <325511.c2214988450@nixpkgs.nixlore.dev>
In-Reply-To: <325511@nixpkgs.nixlore.dev>
References: <325511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325511#issuecomment-2214988450
X-GitHub-Login: Gerg-L
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested on nixos-unstable like so:
```
cd nixos
nix-build -A config.system.build.isoImage -I nixos-config=modules/installer/cd-dvd/installation-cd-minimal.nix default.nix
du -h $(readlink ./result)
```
baseline: `1052810`

git+rysnc: `1072462`
gitMinimal+rsync: `1068182`
git only: `1072098`
rsync only: `1014754`

ok so git vs gitMinimal does not make a significant difference

I would also remove these lines in this PR

<https://github.com/NixOS/nixpkgs/blob/67ab30a1aac28c793dc119a74ceab95643a330f8/nixos/modules/installer/cd-dvd/installation-cd-graphical-base.nix#L59-L61>
other than that looks good
