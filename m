From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Create qbittorrent-nox service
Date: Mon, 29 Jan 2024 15:49:26 +0000
Message-ID: <279716.rc1469800254@nixpkgs.nixlore.dev>
In-Reply-To: <279716.patch.23fc6ca6acd5@nixpkgs.nixlore.dev>
References: <279716@nixpkgs.nixlore.dev> <279716.patch.23fc6ca6acd5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279716#discussion_r1469800254
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/ids.nix b/nixos/modules/misc/ids.nix
> @@ -356,6 +356,7 @@ in
>        rstudio-server = 324;
>        localtimed = 325;
>        automatic-timezoned = 326;
> +      qbittorrent-nox = 327;

This shouldn't be done anymore, you should use (in order of preference):

* systemd's `DynamicUser` (potentially with `User` if you need a named user)
* `users.users.<name>`.

Given the usual approach for HTPC/seedbox services, using `users.users` is probably the way to go.
