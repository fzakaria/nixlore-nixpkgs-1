From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/bupstash: init module
Date: Fri, 12 Jan 2024 16:18:09 +0000
Message-ID: <276866.rc1450664254@nixpkgs.nixlore.dev>
In-Reply-To: <276866.patch.71cd2b435e6a@nixpkgs.nixlore.dev>
References: <276866@nixpkgs.nixlore.dev> <276866.patch.71cd2b435e6a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276866#discussion_r1450664254
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/bupstash.nix b/nixos/modules/services/backup/bupstash.nix
> @@ -0,0 +1,294 @@
> [...]
> +
> +                serviceConfig = {
> +                  Type = "oneshot";
> +                  RuntimeDirectory = "bupstash";
> +                  StateDirectory = "bupstash";
> +                  WorkingDirectory = "/var/lib/bupstash";
> +                  User = job.user;
> +                  Group = job.group;

Personally, I would like to back up things with as an unprivileged user (ideally `DynamicUser=`), but with `CAP_DAC_READ_OVERRIDE`. This allows the service to bypass filesystem permission checks, just like root, so that it can access everything.

This is probably the simplest configuration that enables straightforward system backups to remote machines.

For backing up to a local disk you'd likely want to allow configuring `user` and `group`, so you could provide access to the destination directory, but I wouldn't want a static user/group allocation to be the default.
