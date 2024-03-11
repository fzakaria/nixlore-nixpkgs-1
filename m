From: "willbush" <willbush@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `virt-manager` cannot save preference since nixpkgs-23.11-darwin on macOS
Date: Mon, 11 Mar 2024 04:32:30 +0000
Message-ID: <294640.c1987617395@nixpkgs.nixlore.dev>
In-Reply-To: <294640@nixpkgs.nixlore.dev>
References: <294640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/294640#issuecomment-1987617395
X-GitHub-Login: willbush
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Strange you didn't have a `/etc/machine-id`.

>`systemd` uses per-machine identifier — {manpage}`machine-id(5)` — which must be
>unique and persistent; otherwise, the system journal may fail to list earlier
>boots, etc.

>`systemd` generates a random `machine-id(5)` during boot if it does not already exist,
>and persists it in `/etc/machine-id`.  As such, it suffices to make that file persistent.

 - https://raw.githubusercontent.com/NixOS/nixpkgs/master/nixos/doc/manual/administration/systemd-state.section.md

Are you using a [impermance](https://nixos.wiki/wiki/Impermanence) setup by chance?
