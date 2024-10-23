From: "mrgiles" <mrgiles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] k8sgpt: 0.3.30 -> 0.3.41; move to by-name
Date: Wed, 23 Oct 2024 01:10:40 +0000
Message-ID: <348479.c2430595466@nixpkgs.nixlore.dev>
In-Reply-To: <348479@nixpkgs.nixlore.dev>
References: <348479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348479#issuecomment-2430595466
X-GitHub-Login: mrgiles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I've found out why the PR merge run by the [`nixpks-merge-bot`](https://github.com/NixOS/nixpkgs-merge-bot) fails. The error message is quite obvious but I didn't understand why it didn't fail for other cases. Those cases were migrated by hand, not by the bot. 

The key is in the bot's `merging_strategy.py` code. It basically states that _any_ file that is part of the PR will be checked to see if it is a file present under the `pkgs/by-name` directory. If it isn't, it fails with a list of those offending files.
> pkgs/applications/networking/cluster/k8sgpt/default.nix is not in pkgs/by-name/
pkgs/top-level/all-packages.nix is not in pkgs/by-name/

The reason it failed for my PR is that I've changed the old package file and  I've also deleted its definition from the `pkgs/top-level/all-packages.nix`, so the bot detected those 2 changed files that aren't under `pkgs/by-name` and failed to merge. 

The way the bot is coded is to only merge packages that didn't exist before. For existing packages, there is the manual process or an automated process that it's still being developed, I think.

I'd like to know if I make the changes to include this pkg under `by-name`, if they can still manually merge it. I've just asked in an existing Issue related to this topic, so let's see if we get some answers. Thanks.
