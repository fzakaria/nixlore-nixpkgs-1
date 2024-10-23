From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/transmission: improvements
Date: Wed, 23 Oct 2024 21:02:09 +0000
Message-ID: <350085.c2433457590@nixpkgs.nixlore.dev>
In-Reply-To: <350085@nixpkgs.nixlore.dev>
References: <350085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350085#issuecomment-2433457590
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @ju1m just to make sure: I changed serviceConfig.StateDirectoryMode to cfg.downloadDirPermissions as well. It's needed because other things can't access any subdirectories, if they can't access the parent directory. Alternatively, do you have a better solution?

Right, no I would not change `StateDirectoryMode=` because the better way security-wise is to add users to `services.transmission.group`, or to set `cfg.settings.download-dir` & co. to some path where intended users have access to them (since they are bind-mounted into the `RootDirectory=` using `BindPaths=`, transmission will be able to access them).

Besides, if `cfg.downloadDirPermissions` is null (the default) then `StateDirectoryMode=` [would default to `755` instead of the current `750`](https://www.freedesktop.org/software/systemd/man/latest/systemd.exec.html#RuntimeDirectoryMode=) which would open transmission's state folder read-only to every users. Sure `${cfg.home}/${settingsDir}/settings.json` is forced to `600`, but yet, AFAICS it's not necessary to relax the `750`, just use `services.transmission.group`, which is allowed read-only.
