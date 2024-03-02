From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Update mautrix-telegram service, add user, copy config to writable folder
Date: Sat, 02 Mar 2024 13:58:32 +0000
Message-ID: <292780.c1974803438@nixpkgs.nixlore.dev>
In-Reply-To: <292780@nixpkgs.nixlore.dev>
References: <292780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292780#issuecomment-1974803438
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi!

Quoting Rutherther (2024-03-02 13:57:56)
> There was a problem when I was trying to get mautrix-telegram
> running: If the as_token and hs_token were not set, the service tries
> to make a temporary file inside of /nix/store, and failed since it's
> read only file system. Moreover, to get the as_token and hs_token
> of the service, the user would have to 1. generate the registration
> (done automatically in the preStart), 2. copy the data from the
> registration file, 3. put them to configuration of the service.

The recommended way is to set those tokens through
[services.mautrix-telegram.environmentFile].

This avoids writing those secrets to the still world-readable nix store,
or having stateful secrets which don't play nice with multi-machines setups.

If I recall correctly, the tokens can be arbitrary random strings,
so they can be populated ahead of the first run for the environment files.

[services.mautrix-telegram.environmentFile]: https://search.nixos.org/options?channel=23.11&show=services.mautrix-telegram.environmentFile

> The changes introduced:
>
> - Added mautrix-telegram user, the service is now ran under that user
> - Switched working directory of the service to /var/lib/mautrix-telegram
> - Made the preStart of the service to copy config from nix store to
> /var/lib/mautrix-telegram/config.json, and to replace the as_token,
> hs_token with the ones from registration
>   - this solves the issue of manual copying of as_token and hs_token

Remark above allows a simpler setup without those fisrt proposed changes.
(Although it should probably be made part of the documentation…)

> - Added some systemd hardening flags, based on mautrix-whatsapp
> service config
> - Removed alembic execution as alembic is no longer user with
> mautrix-telegram see changelog

I think we can merge those independently of the other proposed changes.

Could you extract those to another pull request,
with separate commits following the [conventions] of this repository?

[conventions]: https://github.com/NixOS/nixpkgs/blob/master/nixos/README.md#commit-conventions
