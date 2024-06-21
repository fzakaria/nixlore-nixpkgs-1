From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `nvim-tree-sitter.withAllGrammars`: tree sitter grammars are missing
Date: Fri, 21 Jun 2024 14:44:04 +0000
Message-ID: <319784.c2182891522@nixpkgs.nixlore.dev>
In-Reply-To: <319784@nixpkgs.nixlore.dev>
References: <319784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/319784#issuecomment-2182891522
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the fix is really simple, I am pretty sure it's https://github.com/NixOS/nixpkgs/issues/300471#issuecomment-2036778807.

the vim plugins updater does a first pass to fetches the new plugins version, then it loads the lockfile.json from the new version of nvim-treesitter and updates the grammar based on this.

There is a flaw in the vim updater that makes it a lot slower than it should. I have identified it and wanted to fix both at the same time but didn't have time.
