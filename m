From: "PriceHiller" <PriceHiller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovide: 0.12.2 -> 0.13.0
Date: Sun, 19 May 2024 11:38:34 +0000
Message-ID: <312630.c2119204012@nixpkgs.nixlore.dev>
In-Reply-To: <312630@nixpkgs.nixlore.dev>
References: <312630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312630#issuecomment-2119204012
X-GitHub-Login: PriceHiller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@drupol 

After investigating I'm unsure if Neovide has actually been successfully building on `x86_64-darwin` at all. It seems it has had successful builds on `aarch64-darwin` in the past, but the current check is [still pending](https://logs.ofborg.org/?key=nixos/nixpkgs.312630) (?). I'm not too sure how OfBorg works, so I could very well be wrong.

Looking back towards past work on Neovide, the bump from `0.12.1` -> `0.12.2` also failed on `x86_64-darwin` ([See here](https://github.com/NixOS/nixpkgs/pull/284680/checks?check_run_id=20965223762)).

There was some work done to support `aarch64-darwin` though [here](https://github.com/NixOS/nixpkgs/pull/279185).

@ck3d would you be ok with removing `x86_64-darwin` as a supported platform? It seems to have never been really supported in the first place (https://github.com/NixOS/nixpkgs/issues/290611).

Again, not sure what's up with `aarch64-darwin` with OfBorg -- could be just stuck in queue?
