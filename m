From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] akkoma: 3.13.1 -> 3.13.2
Date: Fri, 24 May 2024 01:19:24 +0000
Message-ID: <313794.c2128310634@nixpkgs.nixlore.dev>
In-Reply-To: <313794@nixpkgs.nixlore.dev>
References: <313794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313794#issuecomment-2128310634
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @ju1m Am I correct in my assumption that the addition of the path to the `RuntimeDirectory` list is only so that the directory is automatically created on unit startup?

@illdefined, yes, that's a fresh empty directory created for `RootDirectory=` instead of using `/var/empty` previously which was not compatible with `ProtectSystem=strict` (also implied by `DynamicUser=true`).

> If so, do you think there is alternative way to create the directory that doesn’t affect the `RUNTIME_DIRECTORY` environment variable?

AFAIK, of [all the directories that systemd can create](https://www.freedesktop.org/software/systemd/man/latest/systemd.exec.html#%24RUNTIME_DIRECTORY) for a service (`$RUNTIME_DIRECTORY`, `$STATE_DIRECTORY`, `$CACHE_DIRECTORY`, `$LOGS_DIRECTORY`, `$CONFIGURATION_DIRECTORY` and `$CREDENTIALS_DIRECTORY`), `$RUNTIME_DIRECTORY` is the best fit for the purpose of a confinement `RootDirectory=`.

If I may suggest a fix, I think [nixos/modules/services/web-apps/akkoma.nix](https://github.com/NixOS/nixpkgs/blob/bfb7a882678e518398ce9a31a881538679f6f092/nixos/modules/services/web-apps/akkoma.nix#L281) should not assume that `$RUNTIME_DIRECTORY` is a single path and either be replaced by a hardcoded `/run/akkoma` or maybe avoided entirely by defining some envvars like `environment.RELEASE_COOKIE = "/run/akkoma/cookie";` in the service.
