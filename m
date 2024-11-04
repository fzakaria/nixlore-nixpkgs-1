From: "PaulGrandperrin" <PaulGrandperrin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] perfect_dark: init at 0-unstable-2025-08-25
Date: Mon, 04 Nov 2024 20:33:59 +0000
Message-ID: <306767.c2455647846@nixpkgs.nixlore.dev>
In-Reply-To: <306767@nixpkgs.nixlore.dev>
References: <306767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306767#issuecomment-2455647846
X-GitHub-Login: PaulGrandperrin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @SigmaSquadron !
Thanks for the review, I learned a few things :)

It's 100% NOT clean-room reverse engineered because the original decompilation project (https://github.com/n64decomp/perfect_dark) goal was to be able to recreate from source (C code) the ROM binary exactly, byte for byte.

So basically, they extracted all the MIPS assembly functions and guessed what was the original C code (using IDA, ghidra, or LLMs ...).

How legal is it? I'm pretty sure no legal precedent has been settled in court, so it's very much gray area.
Some people say there are reasons to believe it's legal, but I don't remember the details and it's only speculations.

This is why I decided to mark the project as "unfree" even though the author says the code is MIT.
I think it's far from obvious that the code can be MIT.
And concretely, it safeguards the NixOS infra from future issues by not hosting or building any of this project on Hydra and cache.nixos.org.

Also, there are already a few similar projects in nixpkgs:
https://github.com/NixOS/nixpkgs/blob/nixos-24.05/pkgs/games/sm64ex/sm64ex.nix
https://github.com/NixOS/nixpkgs/blob/nixos-24.05/pkgs/games/shipwright/default.nix
https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/_2/_2ship2harkinian/package.nix
https://github.com/NixOS/nixpkgs/blob/nixos-24.05/pkgs/games/sdlpop/default.nix#L64 (not exactly the same situation but very similar)
