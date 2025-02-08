From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-update: Mistakenly alters `tag` when called via bulk update script
Date: Sat, 08 Feb 2025 01:40:36 +0000
Message-ID: <379898.c2644416098@nixpkgs.nixlore.dev>
In-Reply-To: <379898@nixpkgs.nixlore.dev>
References: <379898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/379898#issuecomment-2644416098
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This affects packages that use a git fetcher for monorepos. I would assume they're not many beyond langchain, langgraph.

I forgot we default to the `update-python-libraries.py` update script for all python derivations 🤦 Means we cannot really check for that.

And r-ryantm just executes `nix-shell maintainers/scripts/update.nix --argstr package python312Packages.langchain-core`, which runs whatever update script has been set for the derivation.
