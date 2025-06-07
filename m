From: "eyJhb" <eyJhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/nextcloud: nextcloud-occ no longer works with envvars
Date: Sat, 07 Jun 2025 10:00:18 +0000
Message-ID: <412675.c2952274836@nixpkgs.nixlore.dev>
In-Reply-To: <412675@nixpkgs.nixlore.dev>
References: <412675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/412675#issuecomment-2952274836
X-GitHub-Login: eyJhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've done this as part of the `nextcloud-setup` systemd service, which runs as `nextcloud`:

https://github.com/NixOS/nixpkgs/blob/4792576cb003c994bd7cc1edada3129def20b27d/nixos/modules/services/web-apps/nextcloud.nix#L1232

Example of what I have done in the past is here:

- https://git.fricloud.dk/fricloud/server-configs/src/commit/038865ba84cefc389947b0b7a115c2c0954650e5/machines/gerd/services/nextcloud.nix#L92-L97
- https://git.fricloud.dk/fricloud/server-configs/src/commit/038865ba84cefc389947b0b7a115c2c0954650e5/machines/gerd/services/nextcloud.nix#L199-L218

Either way, it's now impossible to use any command that would benefit from a envvar, no matter how `nextcloud-occ` is called, which seems inconvenient, as it's meant to be run by a system administrator as well.

I'm however not sure what a "good" solution would be for this,


> I'm not a big fan of that approach anyways: the snippet above invites to forget about unsetting the env after that and every invocation down the road also knows about the password (so yeah, handling secrets via env is problematic).

It's a standalone script, so it's not really a worry in this case, and it's just one use-case that I have. Others might have better ones.
