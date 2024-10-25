From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/transmission: improvements
Date: Fri, 25 Oct 2024 21:42:19 +0000
Message-ID: <350085.rc1817398371@nixpkgs.nixlore.dev>
In-Reply-To: <350085.patch.38bc6ac8f9d1@nixpkgs.nixlore.dev>
References: <350085@nixpkgs.nixlore.dev> <350085.patch.38bc6ac8f9d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350085#discussion_r1817398371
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

Hmm, I think you've misunderstood what I tried to say previously, when I wrote:

> Besides, if cfg.downloadDirPermissions is null (the default) then StateDirectoryMode= [would default to 755 instead of the current 750](https://www.freedesktop.org/software/systemd/man/latest/systemd.exec.html#RuntimeDirectoryMode=) which would open transmission's state folder read-only to every users.

I was describing what would happen **if** we were to use `StateDirectoryMode = cfg.downloadDirPermissions;` but that's no longer the case, so `downloadDirPermissions == null` remains a no-op.

Indeed, the `description` only documents the `If not null,` case, but adding users to `config.transmission.group` is unrelated to that option being `null` or not, it's related to `StateDirectoryMode == "750"`.
