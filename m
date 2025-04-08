From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] beetsPackages.extrafiles: move deprecation behind allowAliases
Date: Tue, 08 Apr 2025 16:52:52 +0000
Message-ID: <395778.c2787091833@nixpkgs.nixlore.dev>
In-Reply-To: <395778@nixpkgs.nixlore.dev>
References: <395778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395778#issuecomment-2787091833
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Could you explain a bit the reasoning behind this change?

These throws get really annoying when you do regular treewide evals on nixpkgs, so we have config.allowAliases to filter theese out.

> Are you saying that we should remove completely such old throw lines, depending on whether aliases are enabled or not?

Yes and that has been common practice in nixpkgs for a long time, see for example aliases.nix and python-aliases.nix, where the throws from top-level and python package set get moved to.

> I'm mostly perplexed why did you bother making such a minor change and sending a PR for it.

Because I don't want to get a huge list of warnings when i eval nixpkgs with `allowAliases = false`, but i should have made this part of a large pr doing this treewide that just a small one.

> Did CI enforce you to nixfmt the file?

Yes, split it up.
