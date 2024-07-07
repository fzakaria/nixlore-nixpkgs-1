From: "scottbot95" <scottbot95@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Overlays have incorrect `stdenv.hostPlatform` starting in NixOS 24.05
Date: Sun, 07 Jul 2024 18:11:03 +0000
Message-ID: <325318.c2212527506@nixpkgs.nixlore.dev>
In-Reply-To: <325318@nixpkgs.nixlore.dev>
References: <325318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/325318#issuecomment-2212527506
X-GitHub-Login: scottbot95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm curious about your usecase

This is in relation to the ethereum.nix project. Specific [this issue](https://github.com/nix-community/ethereum.nix/issues/528). Basically we want to create an overlay which contains all the packages from the ethereum.nix flake that match the system of the hostPlatform. Here is the current implementation (that works pre NixOS 24.05). If you have ideas for a better/more reliable approach I'd love to hear them.

https://github.com/nix-community/ethereum.nix/blob/db24350ee84b877c6d07c252bea4562af95a828c/pkgs/default.nix#L8-L11

> why would you pull system from prev instead of final?

Can you? When I tried to use `final` instead of `prev` in my repro steps, I always run into infinite recursion.
