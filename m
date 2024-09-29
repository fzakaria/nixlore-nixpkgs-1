From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/postgresql: escape initdbArgs
Date: Sun, 29 Sep 2024 19:45:53 +0000
Message-ID: <345341.rc1780157742@nixpkgs.nixlore.dev>
In-Reply-To: <345341.rc1780143205@nixpkgs.nixlore.dev>
References: <345341@nixpkgs.nixlore.dev> <345341.rc1780143205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345341#discussion_r1780157742
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2411.section.md b/nixos/doc/manual/release-notes/rl-2411.section.md
> @@ -569,6 +569,8 @@
> 
>  - `restic` module now has an option for inhibiting system sleep while backups are running, defaulting to off (not inhibiting sleep), available as [`services.restic.backups.<name>.inhibitsSleep`](#opt-services.restic.backups._name_.inhibitsSleep).
> 
> +- The arguments from [](#opt-services.postgresql.initdbArgs) now get shell-escaped.

I do `nix build -L -f nixos/release.nix --arg supportedSystems '[ builtins.currentSystem ]' --builders '' manual` (as a shell alias, obviously).

And yes, it's a short-hand that actually works.
