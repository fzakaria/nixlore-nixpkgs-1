From: "nekowinston" <nekowinston@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mautrix-discord: init mautrix-discord module
Date: Sun, 25 May 2025 10:53:33 +0000
Message-ID: <404871.c2907753323@nixpkgs.nixlore.dev>
In-Reply-To: <404871@nixpkgs.nixlore.dev>
References: <404871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404871#issuecomment-2907753323
X-GitHub-Login: nekowinston
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for working on this. I've actually been running a previous commit of this PR in my infra flake for about a week.

That said, the current module doesn't work for me. `nix-build . -A nixosTests.mautrix-discord` fails with `The option 'nodes.bridge.services.mautrix-discord' does not exist.`
I also see `cfg.package` used in `systemd.services.mautrix-discord-registration.path` but no `mkPackageOption` for `options.services.mautrix-discord.package`.
After fixing that, I also ran into `The option 'services.mautrix-discord.registrationFile' does not exist.`
I think you might've mixed up some commits along the way.
