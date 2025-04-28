From: "kimburgess" <kimburgess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Documentation: How do I add a new tree sitter grammar
Date: Mon, 28 Apr 2025 07:14:33 +0000
Message-ID: <343758.c2834201381@nixpkgs.nixlore.dev>
In-Reply-To: <343758@nixpkgs.nixlore.dev>
References: <343758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/343758#issuecomment-2834201381
X-GitHub-Login: kimburgess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As someone who just stumbled their way through adding a grammar, big +1 to this.

Once/if #402448 merges and I have feedback on if I've grokked the process, happy to take a stab at docs.

Some points to note:

- [Past additions can be seen here](https://github.com/NixOS/nixpkgs/commits/master/pkgs/development/tools/parsing/tree-sitter/update.nix) for context.
- These docs are not correct https://github.com/NixOS/nixpkgs/blob/c403bb0332c10a1b3ae3126daf0565dfbd7e5033/pkgs/development/tools/parsing/tree-sitter/default.nix#L31
The update script expects `GITHUB_TOKEN`.
https://github.com/NixOS/nixpkgs/blob/c403bb0332c10a1b3ae3126daf0565dfbd7e5033/pkgs/development/tools/parsing/tree-sitter/update_impl.py#L99
Attempting to set a PAT under `NIXPKGS_GITHUB_TOKEN` will result in rate limiting and the update failing.
- I'm unsure if there's any automation or process around updates to grammars once added. I've raise #402457 to manually update grammars that are already listed. It would be great to get some info on preferred approach to either automate tracking of upstreams or rely on human led version bumps. If it's the latter, these docs should cover that too.
