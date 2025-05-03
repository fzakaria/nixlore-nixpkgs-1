From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Documentation: How do I add a new tree sitter grammar
Date: Sat, 03 May 2025 19:43:55 +0000
Message-ID: <343758.c2848778268@nixpkgs.nixlore.dev>
In-Reply-To: <343758@nixpkgs.nixlore.dev>
References: <343758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/343758#issuecomment-2848778268
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Once/if https://github.com/NixOS/nixpkgs/pull/402448 merges and I have feedback on if I've grokked the process, happy to take a stab at docs.

your proposition hasn't go unnoticed, and the MR has been merged :) 

> # 3) Set NIXPKGS_GITHUB_TOKEN env variable to avoid api rate limit (Use a Personal Access Token from https://github.com/settings/tokens It does not need any permissions)

This kind of doc should not live there. Duplicating information always end up with out of sync doc. It should just mention the updater and then the user can call the updater's --help. Note that the updater can succeed without a token if you set `--proc=1` (I would say with a 90% success rate, depending on your previous api usage).

There is no automation to update grammars I am aware of. If you are interested you could look at how ryan's bot work.
