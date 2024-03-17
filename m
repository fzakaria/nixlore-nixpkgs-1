From: "SebTM" <SebTM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fzf: 0.47.0 -> 0.48.1
Date: Sun, 17 Mar 2024 12:47:34 +0000
Message-ID: <295978.c2002451370@nixpkgs.nixlore.dev>
In-Reply-To: <295978@nixpkgs.nixlore.dev>
References: <295978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295978#issuecomment-2002451370
X-GitHub-Login: SebTM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @SebTM can you provide more context about and pointers to the removal of the shell completion module? Maybe other PRs that have done so or a README in this repository documenting best practices? That would be helpful for me.

https://github.com/junegunn/fzf/releases/tag/0.48.0
https://github.com/junegunn/fzf/blob/0.48.0/CHANGELOG.md

After seeing that change I checked nixpkgs how other packages using eval to load do that (piping the val to a file to keep behavior or do it by module)

https://github.com/NixOS/nixpkgs/blob/03cce5618f73780156c6cf2b98619d5efd558cee/nixos/modules/programs/zsh/zsh.nix#L68
https://github.com/NixOS/nixpkgs/blob/03cce5618f73780156c6cf2b98619d5efd558cee/nixos/modules/programs/thefuck.nix#L10
https://github.com/NixOS/nixpkgs/blob/03cce5618f73780156c6cf2b98619d5efd558cee/nixos/modules/programs/direnv.nix#L72

so I assumed that could be the preferred way
