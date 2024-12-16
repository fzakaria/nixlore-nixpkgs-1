From: "corbinwunderlich" <corbinwunderlich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: xpraWithNvenc
Date: Mon, 16 Dec 2024 23:25:54 +0000
Message-ID: <363390.c2547112853@nixpkgs.nixlore.dev>
In-Reply-To: <363390@nixpkgs.nixlore.dev>
References: <363390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/363390#issuecomment-2547112853
X-GitHub-Login: corbinwunderlich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The build succeeded for me with `nixos-unstable` [3566ab7](https://github.com/NixOS/nixpkgs/commit/3566ab7246670a43abd2ffa913cc62dad9cdf7d5), I just checked it again. Can you maybe try on that branch. Alternatively I can open a PR if that makes things easier.
> 
> I built with `NIXPKGS_ALLOW_UNFREE=1 nix build --impure ~/nixpkgs\#xpraWithNvenc` if that changes anything.

It works!! I had some issues because I am using a custom nvidia vgpu driver instead of nvidia_x11, but after using `callPackage { withNvenc = true; nvidia_x11 = config.boot.kernelPackages.nvidiaPackages.grid_17_3; }` it works perfectly. Make a PR and I will comment on it (I am not one of the 250 people who can approve PRs)
