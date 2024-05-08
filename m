From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add support for soft-reboot
Date: Wed, 08 May 2024 08:18:10 +0000
Message-ID: <309911.c2100014608@nixpkgs.nixlore.dev>
In-Reply-To: <309911@nixpkgs.nixlore.dev>
References: <309911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309911#issuecomment-2100014608
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It seems the minimal required part of this PR is the two additional upstream units and the wrapper mount point. It's enough for the `nixos-rebuild boot` then `systemctl soft-reboot` workflow to work as `nixos-rebuild boot` already links the system profile to `/nix/var/nix/profiles/system`. There are no need for the `/run/next-system` shenanigans.

Using `/nix/var/nix/profiles/system` is incorrect. See  long-standing issue https://github.com/NixOS/nixpkgs/issues/50300  (which the last commit from this PR fixes; but can maybe be split up into a new PR)

`/nix/var/nix/profiles/system` is not guaranteed to be updated when `nixos-rebuild boot` is run due to the existence of alternative system profiles and specialisations
