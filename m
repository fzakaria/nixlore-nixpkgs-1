From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] linger-users: Fix strict shell checks, fix for mutable users
Date: Mon, 10 Nov 2025 09:44:37 +0000
Message-ID: <363209.rc2509603875@nixpkgs.nixlore.dev>
In-Reply-To: <363209.patch.531d3a9a45e8@nixpkgs.nixlore.dev>
References: <363209@nixpkgs.nixlore.dev> <363209.patch.531d3a9a45e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363209#discussion_r2509603875
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2511.section.md b/nixos/doc/manual/release-notes/rl-2511.section.md
> @@ -379,6 +379,8 @@ and [release notes for v18](https://goteleport.com/docs/changelog/#1800-070325).
>    - In all other cases, you'll need to set this option to `true` yourself.
>    - `boot.isNspawnContainer` being `true` implies [](#opt-boot.isContainer) being `true`.
>  
> +- `users.users.*.linger` now defaults to `null` rather than `false`, meaning NixOS will not attempt to enable or disable lingering for that user account.  In practice, this is unlikely to make a difference for most people, as new users are created without lingering configured, but it means users who use `loginctl` commands to manage lingering imperatively will not have their changes overridden by default.  There is a new, related option, `users.manageLingering`, which can be used to prevent NixOS attempting to manage lingering entirely.

It wasn't immediately clear to me that `null` means you can imperatively manage lingering. Can you make this a little clearer?
