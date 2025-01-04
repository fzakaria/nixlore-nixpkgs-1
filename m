From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Renaming error: option `services.forgejo.settings.DEFAULT.APP_NAME' does not exist.
Date: Sat, 04 Jan 2025 14:22:44 +0000
Message-ID: <370728.c2571318033@nixpkgs.nixlore.dev>
In-Reply-To: <370728@nixpkgs.nixlore.dev>
References: <370728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/370728#issuecomment-2571318033
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What do you mean? Do you not get an "evaluation aborted" message when running `nix eval .#nixosConfigurations.ci.config.services.forgejo.appName` in the above repo?

Yes, it aborts. But there are many things in nixpkgs that you can't directly eval without errors or panics.

I'm still not sure I fully understand the goal of your script. You want to check *all* available options to see if a *disabled* service is configured with non-default options, in _your_ config?

Anyway, I agree this isn't a bug. Given that the list of workarounds listed isn't incredibly long, you'd be better off opening a PR to "fix" the issues rather than filing bugs. But I'd probably re-consider what you're doing and trying to accomplish before attempting to convince all those module owners to accept your changes.
