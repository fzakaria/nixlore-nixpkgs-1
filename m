From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nexusmods-app: add a warning about its experimental state
Date: Tue, 24 Sep 2024 18:00:38 +0000
Message-ID: <344251.c2371954101@nixpkgs.nixlore.dev>
In-Reply-To: <344251@nixpkgs.nixlore.dev>
References: <344251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344251#issuecomment-2371954101
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What happens if you take their advice and do `NexusMods.App uninstall-app`?

This will remove all app state (database) and also reset any games modified using the app to their vanilla state, ready to start fresh with a new version of the app.

I believe this only works correctly when run _before_ updating the app though, since a newer version wouldn't be able to read the old database to know which games to reset.

One thing it **won't** reset is any dynamically installed desktop entries. This will only affect users migrating from 0.4.1 though, or users migrating from a non-nixpkgs package to nixpkgs.

(When **not** built with `INSTALLATION_METHOD_PACKAGE_MANAGER`) the app dynamically installs a desktop entry in `~/.local/share/applications`, this will take precedent over the one we install to `~/.local/state/nix/profiles`. I don't see a good solution to this, or a concise way to explain it to end-users, so I've just ignored it for now.

> If so, I think the upstream docs explain the problem in a suitable way for nixpkgs users...

Agreed. Are you suggesting having a warning that links to upstream's docs is appropriate? (As implemented in this PR)
