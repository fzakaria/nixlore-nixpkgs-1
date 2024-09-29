From: "TheMuso" <TheMuso@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Xorg using software rendering with nvidia drivers in NixOS unstable.
Date: Sun, 29 Sep 2024 07:19:20 +0000
Message-ID: <345017.c2381163014@nixpkgs.nixlore.dev>
In-Reply-To: <345017@nixpkgs.nixlore.dev>
References: <345017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/345017#issuecomment-2381163014
X-GitHub-Login: TheMuso
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The commit I reverted is https://github.com/nixos/nixpkgs/commit/6663591207ae050bfa8421923b981369be4cad48.

In order to prepare a branch with the reverted commit, this is what I did.

1. Make sure you have a local clone of nixpkgs.
2. Check out the nixos-unstable branch under a different local name to be used in your flake. "git checkout -b nixos-unstable-nvidia-revert origin/nixos-unstable"
3. Revert the above commit. "git revert 6663591207ae050bfa8421923b981369be4cad48".
4. Edit your flake.nix to point to the local copy of nixpkgs. "nixpkgs.url = "git+file:///home/themuso/git/nixos/nixpkgs";"
5. Update flake.lock. "nix flake lock --update-input nixpkgs"
6. Rebuild your flake.
