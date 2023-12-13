From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bug: appimage-run fails to run any appimage
Date: Wed, 13 Dec 2023 20:40:06 +0000
Message-ID: <269721.c1854669704@nixpkgs.nixlore.dev>
In-Reply-To: <269721@nixpkgs.nixlore.dev>
References: <269721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/269721#issuecomment-1854669704
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh my goodness, I humbly apologize, the one machine I used to test this has been stuck on using nix-env installed packages vs. the flakes everywhere else, which left `appimage-run` in a pre- 1baab4e14a6c9d5fd0f3e6af144aeeb61e911110.

Okay, now that I've caught up with the times, and bubblewrap seems to be the way to go, I agree.
Bind-mounting the entire /nix area as read-only seems problematic, and at least one other place where the nix-store is bind mounted read-only, the nixos container infrastructure, does indeed make more specific bind-mounts:

https://github.com/NixOS/nixpkgs/blob/9b9778125203413c8c30023be36ff7b8d3db9474/nixos/modules/virtualisation/nixos-containers.nix#L158-L162)

I think changing [the originating code](https://github.com/NixOS/nixpkgs/blob/9b9778125203413c8c30023be36ff7b8d3db9474/pkgs/build-support/build-fhsenv-bubblewrap/default.nix#L194) to use a similarly specific bind-mount is reasonable.
