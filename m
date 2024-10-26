From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/transmission: improvements
Date: Sat, 26 Oct 2024 08:55:31 +0000
Message-ID: <350085.rc1817719345@nixpkgs.nixlore.dev>
In-Reply-To: <350085.rc1817398371@nixpkgs.nixlore.dev>
References: <350085@nixpkgs.nixlore.dev> <350085.rc1817398371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350085#discussion_r1817719345
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/torrent/transmission.nix b/nixos/modules/services/torrent/transmission.nix
> @@ -191,6 +189,10 @@ in
>            and [](#opt-services.transmission.settings.watch-dir).
>            Note that you may also want to change
>            [](#opt-services.transmission.settings.umask).
> +
> +          If `null`, the home and the download directories become

IMHO, `downloadDirPermissions` is a quirk that should not even exist in the first place, since adding users to `services.transmission.group` is both more secure and more idiomatic.

Yet this option lingers and we have to deal with it, I would suggest to improve its `description` by explaining the two main ways to give access to the directories that I explained previously:

> 1. the better way security-wise is to add users to `services.transmission.group`,
> 2. or to set cfg.settings.download-dir & co. to some path where intended users have access to them [and use `settings.umask = "002"` and `downloadDirPermissions = "755"`]
